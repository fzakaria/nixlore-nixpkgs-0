From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.22 -> 9.20.23
Date: Thu, 21 May 2026 10:31:02 +0000
Message-ID: <522600.c4507239092@nixpkgs.nixlore.dev>
In-Reply-To: <522600@nixpkgs.nixlore.dev>
References: <522600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522600#issuecomment-4507239092
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#522600](https://github.com/NixOS/nixpkgs/pull/522600)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522600`
Commit: [`7d0f6bc2125668435dee53730ac2f067fce5494b`](https://github.com/NixOS/nixpkgs/commit/7d0f6bc2125668435dee53730ac2f067fce5494b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d0f6bc2125668435dee53730ac2f067fce5494b..pull/522600/head))
Merge: [`e9e6f5c30873ee7fffb28b959ebf439b22675a97`](https://github.com/NixOS/nixpkgs/commit/e9e6f5c30873ee7fffb28b959ebf439b22675a97)

Logs: https://github.com/bartoostveen/nixpkgs-review-gha/actions/runs/26219352587

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- nixosTests.simple
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 71 packages built:

- acme-sh
- asn
- autofs5
- bash-snippets
- bind
- bind.dev
- dnsutils (bind.dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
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
- python313Packages.pydig
- python313Packages.pydig.dist
- python313Packages.python-xapp
- python313Packages.sss
- python314Packages.pydig
- python314Packages.pydig.dist
- python314Packages.python-xapp
- python314Packages.sss
- sssd
- sssd.debug
- sssd.dev
- sssd.man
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
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64

  :white_check_mark: 20 packages built:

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
- python313Packages.pydig
- python313Packages.pydig.dist
- python314Packages.pydig
- python314Packages.pydig.dist
- testssl
- twa
