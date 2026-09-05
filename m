From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] kdePackages.aerothemeplasma: init at 6.7.0-unstable-2026-08-22; nixos/aerothemeplasma: init module
Date: Sat, 05 Sep 2026 10:45:35 +0000
Message-ID: <560156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560156
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds AeroThemePlasma (https://gitgud.io/aeroshell/atp/aerothemeplasma), an alternative KDE Plasma shell that aims to replicate the look and feel of Windows 7.

1) Packages AeroThemePlasma and its supporting projects:
  - SMOD (https://gitgud.io/aeroshell/smod), the AeroShell KDecoration3 engine
  - AeroShell KWin Components (https://gitgud.io/aeroshell/aeroshell-kwin-components)
  - UAC Polkit Agent (https://gitgud.io/aeroshell/uac-polkit-agent)
  - AeroShell's libplasma fork (https://gitgud.io/aeroshell/libplasma)
  - Windows 7 icon and cursor themes (https://gitgud.io/aeroshell/atp/aerothemeplasma-icons)
  - Windows 7 sound themes (https://gitgud.io/aeroshell/atp/aerothemeplasma-sounds)

2) Adds a NixOS module for AeroThemePlasma,which installs its desktop sessions and provides options for the KWin components, UAC agent, SDDM theme, and asset packages. AeroThemePlasma sessions use a scoped libplasma fork, while regular Plasma sessions continue using stock libplasma.

## Things done

- Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] aarch64-darwin
- Tested, as applicable:
    - [x] [NixOS tests] in [nixos/tests].
    - [ ] [Package tests] at passthru.tests.
    - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran nixpkgs-review on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in ./result/bin/.
- Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
    - [x] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560156
base-commit: bb7275423fc5d509d852a7b17707965c0a5147f7
