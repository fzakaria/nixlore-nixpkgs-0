From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [26.05] flatpak: 1.16.6 -> 1.18.4
Date: Tue, 29 Sep 2026 10:43:48 +0000
Message-ID: <568216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568216
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **flatpak: 1.16.6 -> 1.18.0**
- **flatpak: include flatpak-spawn-env patch**
- **flatpak: 1.18.0 -> 1.18.1**
- **flatpak: 1.18.1 -> 1.18.4**
- **flatpak: ignore prereleases**

Backports #564674

Fixes: CVE-2026-97024, [GHSA-8xgq-v545-vgvf](https://github.com/flatpak/flatpak/security/advisories/GHSA-8xgq-v545-vgvf)
Fixes: CVE-2026-97023, [GHSA-5p67-xh8x-rq54](https://github.com/flatpak/flatpak/security/advisories/GHSA-5p67-xh8x-rq54)
Fixes: CVE-2026-97025, [GHSA-7rvf-rqr3-43j4](https://github.com/flatpak/flatpak/security/advisories/GHSA-7rvf-rqr3-43j4)
Fixes: CVE-2026-97026, [GHSA-r9w3-qx54-qvc8](https://github.com/flatpak/flatpak/security/advisories/GHSA-r9w3-qx54-qvc8)
Fixes: CVE-2026-97027, [GHSA-v64f-hrwr-j4vh](https://github.com/flatpak/flatpak/security/advisories/GHSA-v64f-hrwr-j4vh)
Fixes: CVE-2026-97029, [GHSA-f3p8-vr7v-gxf2](https://github.com/flatpak/flatpak/security/advisories/GHSA-f3p8-vr7v-gxf2)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568216
base-commit: df3269aecfa729dde616d415b07ace1f4435add5
