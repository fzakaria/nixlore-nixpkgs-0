From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifont: 16.0.03 -> 17.0.03, add update script
Date: Fri, 20 Feb 2026 07:30:01 +0000
Message-ID: <492352.c3932166808@nixpkgs.nixlore.dev>
In-Reply-To: <492352@nixpkgs.nixlore.dev>
References: <492352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492352#issuecomment-3932166808
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492352`
Commit: [`2d835824d2616fac4f3dde0f92592ca98d18b3e1`](https://github.com/NixOS/nixpkgs/commit/2d835824d2616fac4f3dde0f92592ca98d18b3e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d835824d2616fac4f3dde0f92592ca98d18b3e1..pull/492352/head))
Merge: [`5284198f5e26d5616cd1cf1513969ccc41ce748b`](https://github.com/NixOS/nixpkgs/commit/5284198f5e26d5616cd1cf1513969ccc41ce748b)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/22211325572

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 27 packages built:

- calamares
- calamares-nixos
- calamares.debug
- console-setup
- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- grub2_ieee1275
- grub2_ieee1275.debug
- grub2_pvgrub_image
- grub2_pvhgrub_image
- grub2_xen
- grub2_xen_pvh
- grub2_xen_pvh.debug
- os-prober
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- timeshift
- timeshift.man
- unifont
- woeusb
- woeusb-ng
- woeusb-ng.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 14 packages built:

- calamares
- calamares-nixos
- calamares.debug
- console-setup
- grub2 (grub2_light)
- grub2.debug (grub2_light.debug)
- grub2_efi
- grub2_efi.debug
- os-prober
- timeshift
- timeshift.man
- unifont
- woeusb-ng
- woeusb-ng.dist

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- nixosTests.simple

  :white_check_mark: 2 packages built:

- console-setup
- unifont

---
### `aarch64-darwin` (sandbox = false)

  :x: 3 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- nixosTests.simple

  :white_check_mark: 2 packages built:

- console-setup
- unifont
