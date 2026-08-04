From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zammad: 7.1.1 -> 7.1.2
Date: Tue, 04 Aug 2026 14:46:14 +0000
Message-ID: <549169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549169
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://zammad.com/en/product/releases/7-1-2

This is a security update. Fixes:

- [GHSA-gp3x-9xm8-rcj6](https://github.com/zammad/zammad/security/advisories/GHSA-gp3x-9xm8-rcj6)
- [GHSA-m9ff-hjr3-93h4](https://github.com/zammad/zammad/security/advisories/GHSA-m9ff-hjr3-93h4)
- [GHSA-r957-vp26-563q](https://github.com/zammad/zammad/security/advisories/GHSA-r957-vp26-563q)
- [GHSA-jvm2-cr58-4qxp](https://github.com/zammad/zammad/security/advisories/GHSA-jvm2-cr58-4qxp)
- [GHSA-6vgm-xxp4-p6jv](https://github.com/zammad/zammad/security/advisories/GHSA-6vgm-xxp4-p6jv)
- [GHSA-32gv-72x5-3983](https://github.com/zammad/zammad/security/advisories/GHSA-32gv-72x5-3983)
- [GHSA-x4f3-367g-m93g](https://github.com/zammad/zammad/security/advisories/GHSA-x4f3-367g-m93g)
- [GHSA-86cc-3ggh-mf2m](https://github.com/zammad/zammad/security/advisories/GHSA-86cc-3ggh-mf2m)
- [GHSA-33p2-cm7w-62g3](https://github.com/zammad/zammad/security/advisories/GHSA-33p2-cm7w-62g3)
- [GHSA-r95m-ghj7-646x](https://github.com/zammad/zammad/security/advisories/GHSA-r95m-ghj7-646x)
- [GHSA-cxjg-4gmf-5xqc](https://github.com/zammad/zammad/security/advisories/GHSA-cxjg-4gmf-5xqc)
- [GHSA-6vh5-pfp2-5rmh](https://github.com/zammad/zammad/security/advisories/GHSA-6vh5-pfp2-5rmh)
- [GHSA-48h2-wv8r-fgp9](https://github.com/zammad/zammad/security/advisories/GHSA-48h2-wv8r-fgp9)
- [GHSA-qh8m-g5vr-7272](https://github.com/zammad/zammad/security/advisories/GHSA-qh8m-g5vr-7272)
- [GHSA-pp8r-x7pp-5qj5](https://github.com/zammad/zammad/security/advisories/GHSA-pp8r-x7pp-5qj5)
- [GHSA-75j9-hpg4-j9f8](https://github.com/zammad/zammad/security/advisories/GHSA-75j9-hpg4-j9f8)
- [GHSA-fpwp-w2p4-hqg7](https://github.com/zammad/zammad/security/advisories/GHSA-fpwp-w2p4-hqg7)
- [GHSA-4x3x-65c5-8hx4](https://github.com/zammad/zammad/security/advisories/GHSA-4x3x-65c5-8hx4)

Also takes care of #547144

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549169
base-commit: fe0400c61ddb45eeb9d939c47fca6ae38ab105ca
