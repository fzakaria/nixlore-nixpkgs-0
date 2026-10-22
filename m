From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.29 -> 9.20.30
Date: Thu, 22 Oct 2026 19:06:28 +0000
Message-ID: <576802.c6348987764@nixpkgs.nixlore.dev>
In-Reply-To: <576802@nixpkgs.nixlore.dev>
References: <576802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576802#issuecomment-6348987764
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576802 --additional-package bind.tests`
Commit: `620ddff3025b3b071a37b9f850206b8a6f93b3d6`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 2 packages failed to build:

- nagiosPlugins.check_wmi_plus
- timeshift-minimal

  ✅ 6 tests built:

- bind.tests.bind
- bind.tests.prometheus-exporter
- bind.tests.kubernetes-dns-single-node
- bind.tests.kubernetes-dns-multi-node
- nixosTests.simple-vm
- nixosTests.simple-container

  ✅ 56 packages built:

- acme-sh
- asn
- bind (bind.tests.withCheck, dnsutils, host)
- autofs5
- bash-snippets
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dig
- dwm-status
- freeipa
- hw-probe
- hypnotix
- inxi
- lbd
- librenms
- monitoring-plugins
- nagiosPlugins.check_ssl_cert
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- pihole
- pihole-web
- python313Packages.pydig
- pix
- python313Packages.python-xapp
- python314Packages.pydig
- python314Packages.python-xapp
- python314Packages.sss
- sssd
- sticky
- python313Packages.sss
- tests.testers.lycheeLinkCheck.network
- nemo-fileroller
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- themechanger
- timeshift
- timeshift-unwrapped
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp-thumbnailers
- xdg-desktop-portal-xapp
- xed-editor
- xepub
- xfce4-settings
- xreader
- xviewer
- testssl

---

timeshift-minimal
<pre>Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:61:6: error: #error --prefix PATH would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as &quot;search the current directory&quot; by shells, execvp() and the dynamic linker, see https:</pre>
