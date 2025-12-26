From: "tayacrystals" <tayacrystals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fluxcd-operator: 0.23.0 -> 0.38.1
Date: Fri, 26 Dec 2025 16:25:24 +0000
Message-ID: <474376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474376
X-GitHub-Login: tayacrystals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates fluxcd-operator from version 0.23.0 to 0.38.1.

## Changes
- Updated version to 0.38.1
- Updated source hash
- Updated vendorHash
- Added `doCheck = false` to disable tests

## Reason for disabling tests
The new version introduced extensive integration tests that require Kubernetes control plane components (etcd) which are not available in the Nix build sandbox. The previous version (0.23.0) had no tests in the `cmd/cli` directory.

## Testing
- Package builds successfully
- Version check passes (verified output: `flux-operator version 0.38.1`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474376
base-commit: cb48717c767376d77c490b2d67f2a6a845deb714
