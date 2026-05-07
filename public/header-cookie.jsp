<%@ page import="com.google.common.net.InternetDomainName" %>
<%@ page import="java.net.URI" %>
<%! public static final String ATV_LOCALE = "ATVLocale";
    public static final String EN = "en";
    public static final String RLJE_TEST = "rlje.test";
%><%
    // Always set locale to 'en' regardless of location
    Cookie cookie = new Cookie(ATV_LOCALE, EN);
    StringBuffer requestUrl = request.getRequestURL();
    if (requestUrl != null) {
        URI uri = new URI(requestUrl.toString());
        String host = uri.getHost();
        String topPrivateDomain;
        if (host.contains(RLJE_TEST)) {
            topPrivateDomain = RLJE_TEST;
        }
        else {
            topPrivateDomain = InternetDomainName.from(host).topPrivateDomain().toString();
        }
        String cookieDomain = "." + topPrivateDomain;
        cookie.setDomain(cookieDomain);
    }
    cookie.setPath("/");
    cookie.setMaxAge(365 * 24 * 60 * 60); // 365 days
    response.addCookie(cookie);
%>
