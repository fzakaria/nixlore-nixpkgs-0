From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ovn: enable tests
Date: Fri, 12 Sep 2025 02:40:53 +0000
Message-ID: <442257.c3283444055@nixpkgs.nixlore.dev>
In-Reply-To: <442257@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257#issuecomment-3283444055
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442257 --package pkgsStatic.ovn`
Commit: `05fa15c83afb82a7115c07ffc9918b84c746f098`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsStatic.ovn

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pkgsStatic.ovn

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- pkgsStatic.ovn

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- pkgsStatic.ovn

---

Error logs: `x86_64-linux`

pkgsStatic.ovn
<pre>make  check-am
make[1]: Entering directory &#x27;/build/source&#x27;
make  tests/atlocal tests/testpki-cacert.pem tests/testpki-test-cert.pem tests/testpki-test-privkey.pem tests/testpki-test-req.pem tests/testpki-test2-cert.pem tests/testpki-test2-privkey.pem tests/testpki-test2-req.pem tests/testpki-main-cert.pem tests/testpki-main-privkey.pem tests/testpki-main-req.pem tests/testpki-hv-cert.pem tests/testpki-hv-privkey.pem tests/testpki-hv-req.pem tests/testpki-hv-foo-cert.pem tests/testpki-hv-foo-privkey.pem tests/testpki-hv-foo-req.pem tests/testpki-hv1-cert.pem tests/testpki-hv1-privkey.pem tests/testpki-hv1-req.pem tests/testpki-hv2-cert.pem tests/testpki-hv2-privkey.pem tests/testpki-hv2-req.pem tests/testpki-hv3-cert.pem tests/testpki-hv3-privkey.pem tests/testpki-hv3-req.pem tests/testpki-hv4-cert.pem tests/testpki-hv4-privkey.pem tests/testpki-hv4-req.pem tests/testpki-hv5-cert.pem tests/testpki-hv5-privkey.pem tests/testpki-hv5-req.pem tests/testpki-hv6-cert.pem tests/testpki-hv6-privkey.pem tests/testpki-hv6-req.pem tests/testpki-hv7-cert.pem tests/testpki-hv7-privkey.pem tests/testpki-hv7-req.pem tests/testpki-hv8-cert.pem tests/testpki-hv8-privkey.pem tests/testpki-hv8-req.pem tests/testpki-hv9-cert.pem tests/testpki-hv9-privkey.pem tests/testpki-hv9-req.pem tests/testpki-hv10-cert.pem tests/testpki-hv10-privkey.pem tests/testpki-hv10-req.pem tests/testpki-hv-1-cert.pem tests/testpki-hv-1-privkey.pem tests/testpki-hv-1-req.pem tests/testpki-hv-2-cert.pem tests/testpki-hv-2-privkey.pem tests/testpki-hv-2-req.pem tests/testpki-hv-10-1-cert.pem tests/testpki-hv-10-1-privkey.pem tests/testpki-hv-10-1-req.pem tests/testpki-hv-10-2-cert.pem tests/testpki-hv-10-2-privkey.pem tests/testpki-hv-10-2-req.pem tests/testpki-hv-20-1-cert.pem tests/testpki-hv-20-1-privkey.pem tests/testpki-hv-20-1-req.pem tests/testpki-hv-20-2-cert.pem tests/testpki-hv-20-2-privkey.pem tests/testpki-hv-20-2-req.pem tests/testpki-vtep-cert.pem tests/testpki-vtep-privkey.pem tests/testpki-vtep-req.pem tests/testpki-hv_gw-cert.pem tests/testpki-hv_gw-privkey.pem tests/testpki-hv_gw-req.pem tests/testpki-pbr-hv-cert.pem tests/testpki-pbr-hv-privkey.pem tests/testpki-pbr-hv-req.pem tests/testpki-gw1-cert.pem tests/testpki-gw1-privkey.pem tests/testpki-gw1-req.pem tests/testpki-gw2-cert.pem tests/testpki-gw2-privkey.pem tests/testpki-gw2-req.pem tests/testpki-gw3-cert.pem tests/testpki-gw3-privkey.pem tests/testpki-gw3-req.pem tests/testpki-gw4-cert.pem tests/testpki-gw4-privkey.pem tests/testpki-gw4-req.pem tests/testpki-gw5-cert.pem tests/testpki-gw5-privkey.pem tests/testpki-gw5-req.pem tests/testpki-ext1-cert.pem tests/testpki-ext1-privkey.pem tests/testpki-ext1-req.pem
make[2]: Entering directory &#x27;/build/source&#x27;
make[2]: &#x27;tests/atlocal&#x27; is up to date.
rm -f tests/pki/stamp
rm -rf tests/pki
/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash /build/source/ovs/utilities/ovs-pki.in --dir=/build/source/tests/pki --log=tests/ovs-pki.log init &amp;&amp; \
cd tests/pki &amp;&amp; \
for cn in test test2 main hv hv-foo hv1 hv2 hv3 hv4 hv5 hv6 hv7 hv8 hv9 hv10 hv-1 hv-2 hv-10-1 hv-10-2 hv-20-1 hv-20-2 vtep hv_gw pbr-hv gw1 gw2 gw3 gw4 gw5 ext1; do \
        /nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash /build/source/ovs/utilities/ovs-pki.in --dir=/build/source/tests/pki --log=tests/ovs-pki.log -u req+sign $cn; \
done &amp;&amp; \
cd ../../ &amp;&amp; \
: &gt; tests/pki/stamp
Creating controllerca...
make[2]: *** [Makefile:4201: tests/pki/stamp] Error 127
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:3212: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:3215: check] Error 2</pre>

---

Error logs: `aarch64-linux`

pkgsStatic.ovn
<pre>make  check-am
make[1]: Entering directory &#x27;/build/source&#x27;
make  tests/atlocal tests/testpki-cacert.pem tests/testpki-test-cert.pem tests/testpki-test-privkey.pem tests/testpki-test-req.pem tests/testpki-test2-cert.pem tests/testpki-test2-privkey.pem tests/testpki-test2-req.pem tests/testpki-main-cert.pem tests/testpki-main-privkey.pem tests/testpki-main-req.pem tests/testpki-hv-cert.pem tests/testpki-hv-privkey.pem tests/testpki-hv-req.pem tests/testpki-hv-foo-cert.pem tests/testpki-hv-foo-privkey.pem tests/testpki-hv-foo-req.pem tests/testpki-hv1-cert.pem tests/testpki-hv1-privkey.pem tests/testpki-hv1-req.pem tests/testpki-hv2-cert.pem tests/testpki-hv2-privkey.pem tests/testpki-hv2-req.pem tests/testpki-hv3-cert.pem tests/testpki-hv3-privkey.pem tests/testpki-hv3-req.pem tests/testpki-hv4-cert.pem tests/testpki-hv4-privkey.pem tests/testpki-hv4-req.pem tests/testpki-hv5-cert.pem tests/testpki-hv5-privkey.pem tests/testpki-hv5-req.pem tests/testpki-hv6-cert.pem tests/testpki-hv6-privkey.pem tests/testpki-hv6-req.pem tests/testpki-hv7-cert.pem tests/testpki-hv7-privkey.pem tests/testpki-hv7-req.pem tests/testpki-hv8-cert.pem tests/testpki-hv8-privkey.pem tests/testpki-hv8-req.pem tests/testpki-hv9-cert.pem tests/testpki-hv9-privkey.pem tests/testpki-hv9-req.pem tests/testpki-hv10-cert.pem tests/testpki-hv10-privkey.pem tests/testpki-hv10-req.pem tests/testpki-hv-1-cert.pem tests/testpki-hv-1-privkey.pem tests/testpki-hv-1-req.pem tests/testpki-hv-2-cert.pem tests/testpki-hv-2-privkey.pem tests/testpki-hv-2-req.pem tests/testpki-hv-10-1-cert.pem tests/testpki-hv-10-1-privkey.pem tests/testpki-hv-10-1-req.pem tests/testpki-hv-10-2-cert.pem tests/testpki-hv-10-2-privkey.pem tests/testpki-hv-10-2-req.pem tests/testpki-hv-20-1-cert.pem tests/testpki-hv-20-1-privkey.pem tests/testpki-hv-20-1-req.pem tests/testpki-hv-20-2-cert.pem tests/testpki-hv-20-2-privkey.pem tests/testpki-hv-20-2-req.pem tests/testpki-vtep-cert.pem tests/testpki-vtep-privkey.pem tests/testpki-vtep-req.pem tests/testpki-hv_gw-cert.pem tests/testpki-hv_gw-privkey.pem tests/testpki-hv_gw-req.pem tests/testpki-pbr-hv-cert.pem tests/testpki-pbr-hv-privkey.pem tests/testpki-pbr-hv-req.pem tests/testpki-gw1-cert.pem tests/testpki-gw1-privkey.pem tests/testpki-gw1-req.pem tests/testpki-gw2-cert.pem tests/testpki-gw2-privkey.pem tests/testpki-gw2-req.pem tests/testpki-gw3-cert.pem tests/testpki-gw3-privkey.pem tests/testpki-gw3-req.pem tests/testpki-gw4-cert.pem tests/testpki-gw4-privkey.pem tests/testpki-gw4-req.pem tests/testpki-gw5-cert.pem tests/testpki-gw5-privkey.pem tests/testpki-gw5-req.pem tests/testpki-ext1-cert.pem tests/testpki-ext1-privkey.pem tests/testpki-ext1-req.pem
make[2]: Entering directory &#x27;/build/source&#x27;
make[2]: &#x27;tests/atlocal&#x27; is up to date.
rm -f tests/pki/stamp
rm -rf tests/pki
/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash /build/source/ovs/utilities/ovs-pki.in --dir=/build/source/tests/pki --log=tests/ovs-pki.log init &amp;&amp; \
cd tests/pki &amp;&amp; \
for cn in test test2 main hv hv-foo hv1 hv2 hv3 hv4 hv5 hv6 hv7 hv8 hv9 hv10 hv-1 hv-2 hv-10-1 hv-10-2 hv-20-1 hv-20-2 vtep hv_gw pbr-hv gw1 gw2 gw3 gw4 gw5 ext1; do \
        /nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash /build/source/ovs/utilities/ovs-pki.in --dir=/build/source/tests/pki --log=tests/ovs-pki.log -u req+sign $cn; \
done &amp;&amp; \
cd ../../ &amp;&amp; \
: &gt; tests/pki/stamp
Creating controllerca...
make[2]: *** [Makefile:4201: tests/pki/stamp] Error 127
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:3212: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:3215: check] Error 2</pre>
