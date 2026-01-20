From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Tue, 20 Jan 2026 05:25:29 +0000
Message-ID: <479404.c3771099837@nixpkgs.nixlore.dev>
In-Reply-To: <479404@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#issuecomment-3771099837
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479404`
Commit: `59731605e84d60b3a05f0d9dc9451d5a1ed72c29`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- openarc

---

Error logs: `aarch64-darwin`

openarc
<pre>libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./util -I/nix/store/26n1vs5p0jl8sr12j5jqcimll05v4qf7-openssl-3.6.0-dev/include -I/nix/store/648r3az3x3w46b6lxs62a71hizdn0xqf-libidn2-2.3.8-dev/include -DCONFIG_BASE=\&quot;/nix/store/i0xmiq3zx494xmz00ij566yg71aqdasv-openarc-1.3.0/etc\&quot; -g -O2 -c libopenarc/arc.c  -fno-common -DPIC -o libopenarc/.libs/libopenarc_la-arc.o
/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./util -I/nix/store/26n1vs5p0jl8sr12j5jqcimll05v4qf7-openssl-3.6.0-dev/include -I/nix/store/648r3az3x3w46b6lxs62a71hizdn0xqf-libidn2-2.3.8-dev/include -DCONFIG_BASE=\&quot;/nix/store/i0xmiq3zx494xmz00ij566yg71aqdasv-openarc-1.3.0/etc\&quot;  -g -O2 -c -o libopenarc/libopenarc_la-arc-canon.lo `test -f &#x27;libopenarc/arc-canon.c&#x27; || echo &#x27;./&#x27;`libopenarc/arc-canon.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./util -I/nix/store/26n1vs5p0jl8sr12j5jqcimll05v4qf7-openssl-3.6.0-dev/include -I/nix/store/648r3az3x3w46b6lxs62a71hizdn0xqf-libidn2-2.3.8-dev/include -DCONFIG_BASE=\&quot;/nix/store/i0xmiq3zx494xmz00ij566yg71aqdasv-openarc-1.3.0/etc\&quot; -g -O2 -c libopenarc/arc-canon.c  -fno-common -DPIC -o libopenarc/.libs/libopenarc_la-arc-canon.o
/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash ./libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I.  -I./util -I/nix/store/26n1vs5p0jl8sr12j5jqcimll05v4qf7-openssl-3.6.0-dev/include -I/nix/store/648r3az3x3w46b6lxs62a71hizdn0xqf-libidn2-2.3.8-dev/include -DCONFIG_BASE=\&quot;/nix/store/i0xmiq3zx494xmz00ij566yg71aqdasv-openarc-1.3.0/etc\&quot;  -g -O2 -c -o libopenarc/libopenarc_la-arc-dns.lo `test -f &#x27;libopenarc/arc-dns.c&#x27; || echo &#x27;./&#x27;`libopenarc/arc-dns.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I./util -I/nix/store/26n1vs5p0jl8sr12j5jqcimll05v4qf7-openssl-3.6.0-dev/include -I/nix/store/648r3az3x3w46b6lxs62a71hizdn0xqf-libidn2-2.3.8-dev/include -DCONFIG_BASE=\&quot;/nix/store/i0xmiq3zx494xmz00ij566yg71aqdasv-openarc-1.3.0/etc\&quot; -g -O2 -c libopenarc/arc-dns.c  -fno-common -DPIC -o libopenarc/.libs/libopenarc_la-arc-dns.o
libopenarc/arc-dns.c:176:29: error: use of undeclared identifier &#x27;HFIXEDSZ&#x27;
  176 |     unsigned char      qbuf[HFIXEDSZ + MAXPACKET];
      |                             ^~~~~~~~
libopenarc/arc-dns.c:183:29: error: use of undeclared identifier &#x27;QUERY&#x27;
  183 |     n = res_nmkquery(statp, QUERY, query, C_IN, type, NULL, 0, NULL, qbuf,
      |                             ^~~~~
libopenarc/arc-dns.c:183:43: error: use of undeclared identifier &#x27;C_IN&#x27;
  183 |     n = res_nmkquery(statp, QUERY, query, C_IN, type, NULL, 0, NULL, qbuf,
      |                                           ^~~~
3 errors generated.
make[2]: *** [Makefile:910: libopenarc/libopenarc_la-arc-dns.lo] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-97280-1954441932/source&#x27;
make[1]: *** [Makefile:1269: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-97280-1954441932/source&#x27;
make: *** [Makefile:613: all] Error 2</pre>
