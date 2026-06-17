From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zammad: 7.0.1 -> 7.1.0
Date: Wed, 17 Jun 2026 13:32:25 +0000
Message-ID: <532672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532672
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://zammad.com/en/product/releases/zammad-7-1

This is a security update. Fixes:

- [GHSA-7fwx-3xr4-qm6w](https://github.com/zammad/zammad/security/advisories/GHSA-7fwx-3xr4-qm6w)
- [GHSA-p3mg-2jxr-hww2](https://github.com/zammad/zammad/security/advisories/GHSA-p3mg-2jxr-hww2)
- [GHSA-q3cr-3wq3-29hx](https://github.com/zammad/zammad/security/advisories/GHSA-q3cr-3wq3-29hx)
- [GHSA-p9xp-gx8r-4397](https://github.com/zammad/zammad/security/advisories/GHSA-p9xp-gx8r-4397)
- [GHSA-4m54-p3mr-22g2](https://github.com/zammad/zammad/security/advisories/GHSA-4m54-p3mr-22g2)
- [GHSA-pf47-8964-pp23](https://github.com/zammad/zammad/security/advisories/GHSA-pf47-8964-pp23)
- [GHSA-96hh-fmj3-h4hp](https://github.com/zammad/zammad/security/advisories/GHSA-96hh-fmj3-h4hp)
- [GHSA-jvcg-5539-vvc3](https://github.com/zammad/zammad/security/advisories/GHSA-jvcg-5539-vvc3)
- [GHSA-6rmm-28j9-q99q](https://github.com/zammad/zammad/security/advisories/GHSA-6rmm-28j9-q99q)
- [GHSA-56jc-34c8-2xq4](https://github.com/zammad/zammad/security/advisories/GHSA-56jc-34c8-2xq4)
- [GHSA-45cx-9mrq-mmcj](https://github.com/zammad/zammad/security/advisories/GHSA-45cx-9mrq-mmcj)
- [GHSA-pv3q-74g5-w7fv](https://github.com/zammad/zammad/security/advisories/GHSA-pv3q-74g5-w7fv)
- [GHSA-374g-4f73-g7m7](https://github.com/zammad/zammad/security/advisories/GHSA-374g-4f73-g7m7)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532672
base-commit: a0e7211cbac5b24a768bb3795a2ddf41b90af40e
