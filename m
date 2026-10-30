From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] incus-lts: backport 7.6 security fixes
Date: Fri, 30 Oct 2026 00:13:43 +0000
Message-ID: <580740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580740
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sourced From:
- https://github.com/lxc/incus/pull/4293
- https://salsa.debian.org/go-team/packages/incus/-/commit/380a16d82b8688d45a6693a7cf42fafb9fbba606

Advisories:
- https://github.com/lxc/incus/security/advisories/GHSA-3wxw-5gh2-j2x2 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-v736-5xp3-jghf (High)
- https://github.com/lxc/incus/security/advisories/GHSA-5c64-j5m6-8433 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-8r3h-vc36-6xpx (High)
- https://github.com/lxc/incus/security/advisories/GHSA-cwg9-8mc4-hf7j (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-8mgx-h4v8-xqv2 (Moderate)
- https://github.com/lxc/incus/security/advisories/GHSA-q9fc-p923-6vp7 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-p45f-gqqj-6qq3 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-xg75-xf37-cph9 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-f7xp-22ph-v444 (Moderate)
- https://github.com/lxc/incus/security/advisories/GHSA-9f75-5fjw-5jvv (Moderate)
- https://github.com/lxc/incus/security/advisories/GHSA-9c46-v3hw-v6m8 (High)
- https://github.com/lxc/incus/security/advisories/GHSA-jcw9-v2ff-8m79 (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-pf5w-m8m6-5265 (Moderate)
- https://github.com/lxc/incus/security/advisories/GHSA-5pgx-q9xx-j3qv (Critical)
- https://github.com/lxc/incus/security/advisories/GHSA-3rgf-297m-775x (High)
- https://github.com/lxc/incus/security/advisories/GHSA-x6pw-mh5w-pq73 (Moderate)
- https://github.com/lxc/incus/security/advisories/GHSA-h2j8-4crh-vhfc (High)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580740
base-commit: 80f26288aac456327e4c2d4c4d0341903cf9dfe7
