From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-bind-exporter: 0.7.0 -> 0.8.0, bind: add json_c support
Date: Thu, 12 Feb 2026 01:04:47 +0000
Message-ID: <489588.c3888096893@nixpkgs.nixlore.dev>
In-Reply-To: <489588@nixpkgs.nixlore.dev>
References: <489588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489588#issuecomment-3888096893
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489588`
Commit: [`754fe82b7993fe65ef0dcfb839dc2491c0cfa122`](https://github.com/NixOS/nixpkgs/commit/754fe82b7993fe65ef0dcfb839dc2491c0cfa122) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/754fe82b7993fe65ef0dcfb839dc2491c0cfa122..pull/489588/head))
Merge: [`644e1e758efa971813514fd0f11da9ad6f9a43b5`](https://github.com/NixOS/nixpkgs/commit/644e1e758efa971813514fd0f11da9ad6f9a43b5)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21928741806

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- python314Packages.sss

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 71 packages built:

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
- inxi.man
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
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- nsdiff.devdoc (perl5Packages.nsdiff.devdoc, perlPackages.nsdiff.devdoc)
- pihole
- pihole-web
- pix
- prometheus-bind-exporter
- python313Packages.python-xapp
- python313Packages.sss
- python314Packages.python-xapp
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
- xfce4-settings
- xreader
- xviewer

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- nixosTests.simple
- python314Packages.sss
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 65 packages built:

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
- inxi.man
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
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- nsdiff.devdoc (perl5Packages.nsdiff.devdoc, perlPackages.nsdiff.devdoc)
- pihole
- pihole-web
- pix
- prometheus-bind-exporter
- python313Packages.python-xapp
- python313Packages.sss
- python314Packages.python-xapp
- sssd
- sticky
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
- xfce4-settings
- xreader
- xviewer

---
### `x86_64-darwin` (sandbox = false)

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :x: 2 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- nixosTests.simple

  :white_check_mark: 17 packages built:

- acme-sh
- asn
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- dig (dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man)
- inxi
- inxi.man
- nagiosPlugins.check_ssl_cert
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- nsdiff.devdoc (perl5Packages.nsdiff.devdoc, perlPackages.nsdiff.devdoc)
- prometheus-bind-exporter
- testssl
- twa

---
### `aarch64-darwin` (sandbox = false)

  :fast_forward: 1 package marked as broken and skipped:

- nmapsi4

  :x: 3 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- nixosTests.simple

  :white_check_mark: 17 packages built:

- acme-sh
- asn
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- dig (dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man)
- inxi
- inxi.man
- nagiosPlugins.check_ssl_cert
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- nsdiff.devdoc (perl5Packages.nsdiff.devdoc, perlPackages.nsdiff.devdoc)
- prometheus-bind-exporter
- testssl
- twa
