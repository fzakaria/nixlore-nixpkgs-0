From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.16 -> 9.20.17
Date: Wed, 24 Dec 2025 03:01:08 +0000
Message-ID: <472649.c3688498920@nixpkgs.nixlore.dev>
In-Reply-To: <472649@nixpkgs.nixlore.dev>
References: <472649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472649#issuecomment-3688498920
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472649 --additional-package bind.passthru.tests`
Commit: `3ba8e8f94cd4b0231647e3552c8e71a474e2a5f4`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- bind.passthru.tests.prometheus-exporter
- bind.passthru.tests.withCheck
- bind.passthru.tests.withCheck.dev
- bind.passthru.tests.withCheck.dnsutils
- bind.passthru.tests.withCheck.host
- bind.passthru.tests.withCheck.lib
- bind.passthru.tests.withCheck.man

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 74 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- bind.passthru.tests.bind
- bind.passthru.tests.kubernetes-dns-multi-node
- bind.passthru.tests.kubernetes-dns-single-node
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dig (dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man)
- dwm-status
- freeipa
- gnome-nettool
- hw-probe
- hypnotix
- inxi
- lbd
- librenms
- monitoring-plugins
- nagiosPlugins.check_ssl_cert
- nagiosPlugins.check_wmi_plus
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- nsdiff (perl540Packages.nsdiff, perlPackages.nsdiff)
- nsdiff.devdoc (perl540Packages.nsdiff.devdoc, perlPackages.nsdiff.devdoc)
- perl538Packages.nsdiff
- perl538Packages.nsdiff.devdoc
- pihole
- pihole-web
- pix
- python312Packages.python-xapp
- python312Packages.sss
- python313Packages.python-xapp
- python313Packages.sss
- sssd
- sticky
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-minimal.man
- timeshift-unwrapped
- timeshift-unwrapped.man
- timeshift.man
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp-thumbnailers
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xreader
- xviewer

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- bind.passthru.tests.withCheck
- bind.passthru.tests.withCheck.dev
- bind.passthru.tests.withCheck.dnsutils
- bind.passthru.tests.withCheck.host
- bind.passthru.tests.withCheck.lib
- bind.passthru.tests.withCheck.man

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 72 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- bind.passthru.tests.bind
- bind.passthru.tests.prometheus-exporter
- blueberry
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dig (dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man)
- dwm-status
- freeipa
- gnome-nettool
- hw-probe
- hypnotix
- inxi
- lbd
- librenms
- monitoring-plugins
- nagiosPlugins.check_ssl_cert
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nemo.man
- nsdiff (perl540Packages.nsdiff, perlPackages.nsdiff)
- nsdiff.devdoc (perl540Packages.nsdiff.devdoc, perlPackages.nsdiff.devdoc)
- perl538Packages.nsdiff
- perl538Packages.nsdiff.devdoc
- pihole
- pihole-web
- pix
- python312Packages.python-xapp
- python312Packages.sss
- python313Packages.python-xapp
- python313Packages.sss
- sssd
- sticky
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-minimal.man
- timeshift-unwrapped
- timeshift-unwrapped.man
- timeshift.man
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp-thumbnailers
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xreader
- xviewer

---

Error logs: `x86_64-linux`

bind.passthru.tests.prometheus-exporter
<pre>bind # [    7.823860] named[852]: automatic empty zone: 123.100.IN-ADDR.ARPA
bind # [    7.825506] named[852]: automatic empty zone: 124.100.IN-ADDR.ARPA
bind # [    7.827152] named[852]: automatic empty zone: 125.100.IN-ADDR.ARPA
bind: output:
bind # [    7.828770] named[852]: automatic empty zone: 126.100.IN-ADDR.ARPA
bind # [    7.830255] named[852]: automatic empty zone: 127.100.IN-ADDR.ARPA
bind # [    7.831546] named[852]: automatic empty zone: 0.IN-ADDR.ARPA
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 4, in &lt;module&gt;
!!!     bind.succeed(
!!!
!!! RequestedAssertionFailed: command `curl -sSf http://localhost:9119/metrics | grep &#x27;bind_query_recursions_total 0&#x27;` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
bind # [    7.832707] named[852]: automatic empty zone: 127.
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>

bind.passthru.tests.withCheck
<pre># FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/isc/test-suite.log for debugging.
Some test(s) failed.  Please report this to https://gitlab.isc.org/isc-projects/bind9/-/issues/new?issuable_template=Bug,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[5]: *** [Makefile:1888: test-suite.log] Error 1
make[5]: Leaving directory &#x27;/build/bind-9.20.17/tests/isc&#x27;
make[4]: *** [Makefile:2023: check-TESTS] Error 2
make[4]: Leaving directory &#x27;/build/bind-9.20.17/tests/isc&#x27;
make[3]: *** [Makefile:2410: check-am] Error 2
make[3]: Leaving directory &#x27;/build/bind-9.20.17/tests/isc&#x27;
make[2]: *** [Makefile:2412: check] Error 2
make[2]: Leaving directory &#x27;/build/bind-9.20.17/tests/isc&#x27;
make[1]: *** [Makefile:525: unit-recursive] Error 1
make[1]: Leaving directory &#x27;/build/bind-9.20.17/tests&#x27;
make: *** [Makefile:635: unit-recursive] Error 1</pre>

---

Error logs: `aarch64-linux`

bind.passthru.tests.withCheck
<pre># FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/isc/test-suite.log for debugging.
Some test(s) failed.  Please report this to https://gitlab.isc.org/isc-projects/bind9/-/issues/new?issuable_template=Bug,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[5]: *** [Makefile:1888: test-suite.log] Error 1
make[5]: Leaving directory &#x27;/build/bind-9.20.17/tests/isc&#x27;
make[4]: *** [Makefile:2023: check-TESTS] Error 2
make[4]: Leaving directory &#x27;/build/bind-9.20.17/tests/isc&#x27;
make[3]: *** [Makefile:2410: check-am] Error 2
make[3]: Leaving directory &#x27;/build/bind-9.20.17/tests/isc&#x27;
make[2]: *** [Makefile:2412: check] Error 2
make[2]: Leaving directory &#x27;/build/bind-9.20.17/tests/isc&#x27;
make[1]: *** [Makefile:525: unit-recursive] Error 1
make[1]: Leaving directory &#x27;/build/bind-9.20.17/tests&#x27;
make: *** [Makefile:635: unit-recursive] Error 1</pre>
