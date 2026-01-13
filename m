From: "douglaz" <douglaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sparrow: 2.2.3 -> 2.3.1
Date: Tue, 13 Jan 2026 23:56:29 +0000
Message-ID: <479870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479870
X-GitHub-Login: douglaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
Update Sparrow Bitcoin wallet to version 2.3.1.

## Changes
- Version bump 2.2.3 → 2.3.1
- Added removal of new platform-specific native libs (DragonFlyBSD x86-64, FreeBSD aarch64, LoongArch, RISC-V)
- Added JFR module access required by updated JDBI dependency

## Testing
- [x] Built on x86_64-linux
- [ ] Built on aarch64-linux
- [x] Application launches successfully
- [x] Wallet operations work (open wallet tested)

cc @msgilligan @_1000101

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479870
base-commit: 412215a32a1c708e783419588e5d4ca481b7d004
