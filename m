From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bind: 9.20.24 -> 9.20.26, fix tests, enable structuredAttrs, adopt
Date: Sat, 27 Jun 2026 15:49:15 +0000
Message-ID: <536032.c4818923865@nixpkgs.nixlore.dev>
In-Reply-To: <536032@nixpkgs.nixlore.dev>
References: <536032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536032#issuecomment-4818923865
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 536032 --additional-package bind.passthru.tests`
Commit: [`c78ff6923eb6a31bc92fe264ff12ef46bd97fae2`](https://github.com/NixOS/nixpkgs/commit/c78ff6923eb6a31bc92fe264ff12ef46bd97fae2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c78ff6923eb6a31bc92fe264ff12ef46bd97fae2..pull/536032/head))
Merge: [`0f865e80131e7c0353eb954b93c2d341ab8fcc1e`](https://github.com/NixOS/nixpkgs/commit/0f865e80131e7c0353eb954b93c2d341ab8fcc1e)

Triggered by @bartoostveen (50515369)
Logs: https://github.com/bartoostveen/nixpkgs-review-gha/actions/runs/28290136896/attempts/1

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 8 packages failed to build:

- bind.passthru.tests.bind
- bind.passthru.tests.prometheus-exporter
- nixosTests.simple-container
- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
:white_check_mark: 54 packages built:

- acme-sh
- asn
- autofs5
- bash-snippets
- bind (dnsutils, host)
- bind.passthru.tests.withCheck
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dig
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
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- pihole
- pihole-web
- pix
- python313Packages.pydig
- python313Packages.python-xapp
- python313Packages.sss
- python314Packages.pydig
- python314Packages.python-xapp
- python314Packages.sss
- sssd
- sticky
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp-thumbnailers
- xdg-desktop-portal-xapp
- xed-editor
- xfce4-settings
- xreader
- xviewer

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- bind.passthru.tests.prometheus-exporter
:x: 14 packages failed to build:

- acme-sh
- asn
- bind (bind.passthru.tests.withCheck, dnsutils, host)
- bind.passthru.tests.bind
- darwin.linux-builder
- darwin.linux-builder-x86_64
- dig
- inxi
- nagiosPlugins.check_ssl_cert
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- python313Packages.pydig
- python314Packages.pydig
- testssl
- twa
