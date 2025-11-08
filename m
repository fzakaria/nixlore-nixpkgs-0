From: "RienkMarsman" <RienkMarsman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dioxus-cli: 0.6.3 -> 0.7.1
Date: Sat, 08 Nov 2025 14:31:56 +0000
Message-ID: <459768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459768
X-GitHub-Login: RienkMarsman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Updates `dioxus-cli` from version 0.6.3 to 0.7.1.

### Changes
- Updated version to 0.7.1
- Updated source and cargo hashes
- Removed obsolete patch for wasm-opt target directory (fixed upstream)
- Removed `optimizations` build feature (no longer exists in 0.7.1)
- Removed postPatch for wasm-opt-sys (no longer needed)
- Added skip for `test_harnesses::run_harness` test (requires external directory not present in build)

### Testing
- ✅ Built successfully on x86_64-linux
- ✅ All tests pass (4 passed, 6 skipped)
- ✅ Binary runs: `dx --version` returns `0.7.1`

## Checklist

- [x] Tested compilation on x86_64-linux
- [ ] Tested compilation on aarch64-linux (unable to test)
- [ ] Tested compilation on x86_64-darwin (unable to test)
- [ ] Tested compilation on aarch64-darwin (unable to test)
- [x] Tested basic functionality
- [x] All tests pass
- [x] Added release notes (not applicable - patch release)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/459768
base-commit: 657a5d81d6cf8988573e825e8ba1c5bccfd3538f
