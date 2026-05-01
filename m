From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.meraki: 2.1.0 -> 3.0.1
Date: Fri, 01 May 2026 21:37:07 +0000
Message-ID: <515624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515624
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Update meraki from 2.1.0 to 3.0.1. Supersedes #504801.

Notable upstream changes:
- Build system switched from poetry-core/setuptools to hatchling
- Runtime dependencies simplified to just `aiohttp` and `requests`
- Requires Python >= 3.11

[Release notes](https://github.com/meraki/dashboard-api-python/releases/tag/3.0.1)

> **Note:** `pythonRelaxDeps` is used for `aiohttp` because nixpkgs master currently has 3.13.4 while meraki 3.0.1 requires >=3.13.5. The bump to 3.13.5 is already on `staging`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515624
base-commit: 34a79ce1ee0085ce129c00be06b9960d9205180d
