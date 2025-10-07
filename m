From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox
Date: Tue, 07 Oct 2025 23:27:47 +0000
Message-ID: <449343.c3379025414@nixpkgs.nixlore.dev>
In-Reply-To: <449343@nixpkgs.nixlore.dev>
References: <449343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449343#issuecomment-3379025414
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building the system configuration...
warning: download buffer is full; consider increasing the 'download-buffer-size' setting
error: Cannot build '/nix/store/xx5knmz2hpbmkcqxjv4hd2ln6f92vb3g-virtualbox-7.2.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/17l0qh41s8kadagdih8pqif0qrqp750i-virtualbox-7.2.0
         /nix/store/3g2gcmhpz4by4sm28sx47aqxak8ngky5-virtualbox-7.2.0-modsrc
       Last 25 log lines:
       >   594 | static int rtHttpUpdateProxyConfig(PRTHTTPINTERNAL pThis, curl_proxytype enmProxyType, const char *pszHost,
       >       |                                                           ~~~~~~~~~~~~~~~^~~~~~~~~~~~
       > /build/VirtualBox-7.2.0/src/VBox/Runtime/generic/http-curl.cpp: In function 'int RTHttpQueryProxyInfoForUrl(RTHTTP, const char*, PRTHTTPPROXYINFO)':
       > /build/VirtualBox-7.2.0/src/VBox/Runtime/generic/http-curl.cpp:3621:17: warning: case value '0' not in enumerated type 'curl_proxytype' [-Wswitch]
       >  3621 |                 case CURLPROXY_HTTP:
       >       |                 ^~~~
       > /build/VirtualBox-7.2.0/src/VBox/Runtime/generic/http-curl.cpp:3624:17: warning: case value '1' not in enumerated type 'curl_proxytype' [-Wswitch]
       >  3624 |                 case CURLPROXY_HTTP_1_0:
       >       |                 ^~~~
       > /build/VirtualBox-7.2.0/src/VBox/Runtime/generic/http-curl.cpp:3631:17: warning: case value '2' not in enumerated type 'curl_proxytype' [-Wswitch]
       >  3631 |                 case CURLPROXY_HTTPS:
       >       |                 ^~~~
       > /build/VirtualBox-7.2.0/src/VBox/Runtime/generic/http-curl.cpp:3636:17: warning: case value '4' not in enumerated type 'curl_proxytype' [-Wswitch]
       >  3636 |                 case CURLPROXY_SOCKS4:
       >       |                 ^~~~
       > /build/VirtualBox-7.2.0/src/VBox/Runtime/generic/http-curl.cpp:3640:17: warning: case value '5' not in enumerated type 'curl_proxytype' [-Wswitch]
       >  3640 |                 case CURLPROXY_SOCKS5:
       >       |                 ^~~~
       > /build/VirtualBox-7.2.0/src/VBox/Runtime/generic/http-curl.cpp:3637:17: warning: case value '6' not in enumerated type 'curl_proxytype' [-Wswitch]
       >  3637 |                 case CURLPROXY_SOCKS4A:
       >       |                 ^~~~
       > /build/VirtualBox-7.2.0/src/VBox/Runtime/generic/http-curl.cpp:3641:17: warning: case value '7' not in enumerated type 'curl_proxytype' [-Wswitch]
       >  3641 |                 case CURLPROXY_SOCKS5_HOSTNAME:
       >       |                 ^~~~
       > kmk: *** [/build/VirtualBox-7.2.0/kBuild/footer-pass2-compiling-targets.kmk:277: /build/VirtualBox-7.2.0/out/linux.amd64/release/obj/VBoxRT/generic/http-curl.o] Error 1
       For full logs, run:
```
