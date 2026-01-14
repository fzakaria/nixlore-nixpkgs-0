From: "ltpie123" <ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.azure-mgmt-msi: 7.0.0 -> 7.1.0
Date: Wed, 14 Jan 2026 21:46:20 +0000
Message-ID: <480173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480173
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates azure-mgmt-msi from 7.0.0 to 7.1.0.

This update adds support for the new API version v2024_11_30, which is required by azure-cli 2.82.0.

### Changes
- Updated version from 7.0.0 to 7.1.0
- Changed pname in fetchPypi from `azure-mgmt-msi` to `azure_mgmt_msi` (follows PyPI naming convention)
- Removed `extension = "zip"` as the new version uses .tar.gz
- Updated hash to match new version

### Upstream Release Notes
https://pypi.org/project/azure-mgmt-msi/7.1.0/

#### Features Added
- Model Identity has a new parameter isolation_scope
- Model IdentityUpdate has a new parameter isolation_scope

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480173
base-commit: 54946198262b67e7286ae8922ac044dccdd6db20
