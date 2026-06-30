From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jellyfin-mpv-shim: 2.9.0 -> 2.10.0, minor cleanup
Date: Tue, 30 Jun 2026 22:25:59 +0000
Message-ID: <537200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side effect: this removes many deps from my system:
```
assimp: 6.0.5 → ∅, -14.0 MiB
binutils-wrapper: -55.3 KiB
clang: 21.1.8 → ∅, -863.7 MiB
clang-wrapper: 21.1.8 → ∅, -71.8 KiB
compiler-rt-libc: 21.1.8 → ∅, -36.4 MiB
jellyfin-mpv-shim: 2.9.0 → 2.10.0, 268.8 KiB
pyside6: 6.11.0 → ∅, -50.4 MiB
python3.13-bottle: 0.13.4 → ∅, -853.2 KiB
python3.13-jinja2: 3.1.6 → ∅, -1.8 MiB
python3.13-proxy-tools: 0.1.0 → ∅, -37.4 KiB
python3.13-python-mpv-jsonipc: 1.2.1 → 1.2.2
python3.13-pywebview: 6.1 → ∅, -2.6 MiB
python3.13-qtpy: 2.4.3 → ∅, -792.9 KiB
python3.13-tkinter: 3.13.13 → ∅, -1.2 MiB
qt3d: 6.11.1 → ∅, -20.2 MiB
qtcharts: 6.11.1 → ∅, -5.8 MiB
qtdatavis3d: 6.11.1 → ∅, -4.2 MiB
qthttpserver: 6.11.1 → ∅, -520.0 KiB
qtnetworkauth: 6.11.1 → ∅, -645.5 KiB
qtremoteobjects: 6.11.1 → ∅, -2.6 MiB
qtscxml: 6.11.1 → ∅, -3.2 MiB
qtserialbus: 6.11.1 → ∅, -1.4 MiB
shiboken6: 6.11.0 → ∅, -654.4 KiB
shiboken6-generator: 6.11.0 → ∅, -4.2 MiB
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/537200
base-commit: c693c1d415d17556f79b048455b13b5ea7d41c13
