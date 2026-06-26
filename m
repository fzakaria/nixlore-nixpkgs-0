From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] incus: 7.1.0 -> 7.2.0; incus-lts: backport 7.2 security fixes
Date: Fri, 26 Jun 2026 06:53:20 +0000
Message-ID: <535509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535509
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/incus/releases/tag/v7.2.0

Advisories:
- https://github.com/lxc/incus/security/advisories/GHSA-48q5-w887-33wv (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-73hr-m85f-64v9 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-vxp5-584q-c479 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-2q3f-q5pq-g8wv (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-v6mj-8pf4-hhw4 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-f6m5-xw2g-xc4x (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-c9f5-j9c3-mhrg (High)
- https://github.com/lxc/incus/security/advisories/GHSA-64f3-v33m-w89f (High)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/535509
base-commit: 5699094b6a1b7632f8dbe7545798acd9ef5834ce
