From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] incus: 6.23.0 -> 7.0.0; incus-lts: 6.0.6-unstable-2026-03-27 -> 7.0.0
Date: Sat, 02 May 2026 11:46:09 +0000
Message-ID: <515853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515853
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/incus/releases/tag/v7.0.0

Announcement: https://discuss.linuxcontainers.org/t/incus-7-0-lts-has-been-released/26641

Patchsets:
- https://github.com/zabbly/incus/commit/cd1412344be5fc6dabb25b4f9095eee2ab7cd7bf
- https://github.com/zabbly/incus/commit/8b47b2222b3d5eb4b67417d3586b35ffae630752
- https://github.com/zabbly/incus/commit/6d3f94b0f5a3cef7bd9f20da4057769f07f63805

Advisories:
- https://github.com/lxc/incus/security/advisories/GHSA-8gw4-p4wq-4hcv (Moderate)
- https://github.com/lxc/incus/security/advisories/GHSA-gc7j-g665-rxr9 (Moderate)
  #517666
- https://github.com/lxc/incus/security/advisories/GHSA-r7w7-mmxr-47r9 (Moderate)
- https://github.com/lxc/incus/security/advisories/GHSA-4m88-wxj4-9qj6 (Moderate)
  #517664
- https://github.com/lxc/incus/security/advisories/GHSA-fwj8-62r8-8p8m (Moderate)
  https://github.com/NixOS/nixpkgs/issues/518012
- https://github.com/lxc/incus/security/advisories/GHSA-x5r6-jr56-89pv (Moderate)
  https://github.com/NixOS/nixpkgs/issues/518009
- https://github.com/lxc/incus/security/advisories/GHSA-98vh-x9cx-9cfp (Moderate)
  https://github.com/NixOS/nixpkgs/issues/518014
- https://github.com/lxc/incus/security/advisories/GHSA-c839-4qxr-j4x3 (Low)
  #517660
- https://github.com/lxc/incus/security/advisories/GHSA-67wx-r9xr-x75x (Low)
  https://github.com/NixOS/nixpkgs/issues/518342

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. (only tested x86_64-linux)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515853
base-commit: 092c7273c59d0dad73ea74f5084441b6f819adcf
