From: "Acconut" <Acconut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] tusd: 2.9.2 -> 2.10.4
Date: Tue, 08 Dec 2026 20:55:14 +0000
Message-ID: <599567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599567
X-GitHub-Login: Acconut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #595816 to `release-26.05`.

Auto-backport failed because this branch still had tusd 2.9.2 (cherry-pick expected 2.10.2). Same package update as on master / the successful [26.11 backport](https://github.com/NixOS/nixpkgs/pull/599564).

Fixes https://github.com/NixOS/nixpkgs/issues/599408 (CVE-2026-144622 / [GHSA-xgf2-wxx4-3r42](https://github.com/tus/tusd/security/advisories/GHSA-xgf2-wxx4-3r42); also covers [GHSA-4jc4-7xx3-gfcv](https://github.com/tus/tusd/security/advisories/GHSA-4jc4-7xx3-gfcv)). Earliest fixed upstream release is 2.10.3.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) (draft; assisted by Cursor for the version/hash bump and PR text — please review before marking ready).
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].

> [!TIP]
> If you maintain all packages touched by this pull request, and they are all located under `pkgs/by-name/*`, you can comment **`@NixOS/nixpkgs-merge-bot merge`** to automatically merge this PR once it is marked ready.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599567
base-commit: 90a8885c6896a1503822d5fd7761fecf51438c48
