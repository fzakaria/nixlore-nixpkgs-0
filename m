From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] glances: 4.5.0.5 -> 4.5.2
Date: Wed, 25 Mar 2026 07:10:14 +0000
Message-ID: <503276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503276
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/nicolargo/glances/releases/tag/v4.5.2
Diff: https://github.com/nicolargo/glances/compare/v4.5.0.5...v4.5.2

Resolves #498812 ([CVE-2026-30928](https://nvd.nist.gov/vuln/detail/CVE-2026-30928))
Resolves #498818 ([CVE-2026-30930](https://nvd.nist.gov/vuln/detail/CVE-2026-30930))

Fixed CVEs:
- [CVE-2026-32610](https://github.com/advisories/GHSA-9jfm-9rc6-2hfq)
- [CVE-2026-32609](https://github.com/advisories/GHSA-cvwp-r2g2-j824)
- [CVE-2026-32632](https://github.com/advisories/GHSA-hhcg-r27j-fhv9)
- [CVE-2026-32596](https://github.com/advisories/GHSA-wvxv-4j8q-4wjq)
- [CVE-2026-32611](https://github.com/advisories/GHSA-49g7-2ww7-3vf5)
- [CVE-2026-32608](https://github.com/advisories/GHSA-vcv2-q258-wrg7)
- [CVE-2026-32634](https://github.com/advisories/GHSA-vx5f-957p-qpvm)
- [CVE-2026-32633](https://github.com/advisories/GHSA-r297-p3v4-wp8m)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/503276
base-commit: 2b772c21c564364cfb5ea92c930178f0400a645c
