From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] catimg: fix build with cmake 4
Date: Wed, 08 Oct 2025 12:41:38 +0000
Message-ID: <449906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449906
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Fixes catimg build failure with CMake 4
- CMake 4 removed compatibility with versions < 3.5, causing build to fail
- Sets `CMAKE_POLICY_VERSION_MINIMUM` to 3.5 to restore compatibility

## Test plan
- [x] Built catimg successfully with `nix-build -A catimg`
- [x] Build completed without errors

Fixes #449801

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449906
base-commit: 77dd482f7f3b5e331a98a80a2d75874c116d8d4d
