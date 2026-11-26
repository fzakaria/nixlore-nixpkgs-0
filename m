From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ocl-icd: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 26 Nov 2026 10:40:17 +0000
Message-ID: <593547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593547
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

There are actually two `.pc` files in this package, but they have different versions - anyone know what's going on?
```
building '/nix/store/19im9djdq0mpgzx29ifgnyl51rqdfdyp-check-pkg-config-ocl-icd.drv'...
checking pkg-config module OpenCL in /nix/store/0gq8vwx81lgapqv86f6gz0ijydmlmk40-ocl-icd-2.3.5
ℹ️ pkg-config module OpenCL exists at version 3.1 != 2.3.5 (drv version)
checking pkg-config module ocl-icd in /nix/store/0gq8vwx81lgapqv86f6gz0ijydmlmk40-ocl-icd-2.3.5
✅ pkg-config module ocl-icd exists and has version 2.3.5
building '/nix/store/by5c5pjkmg90zdms71575ckm55q5bf77-check-meta-pkg-config-modules-for-ocl-icd-2.3.5.drv'...
/nix/store/r76mscin2nxflr02469w5w8jhnvq5dpx-check-meta-pkg-config-modules-for-ocl-icd-2.3.5
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593547
base-commit: 0fc7af4bf70ae1abb86e8f7fe00e2fafbe06dc23
