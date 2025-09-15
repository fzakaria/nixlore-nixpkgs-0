From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] insomnia: 11.0.1 -> 11.6.0
Date: Mon, 15 Sep 2025 16:52:04 +0000
Message-ID: <443207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443207
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Updates Insomnia API client from version 11.0.1 to 11.6.0  
- Updated package hashes for all supported platforms (Linux AppImage, macOS DMG)
- Verified the package builds successfully locally

## Changes in 11.6.0

- Fixed cloud sync issues
- Resolved workspace creation problem on Windows
- Improved error handling for send requests
- Fixed preference panel crash on login page  
- Addressed cookie string truncation

## Test plan

- [x] Updated version and hashes in package.nix
- [x] Verified package builds successfully with `nix-build -A insomnia` (Linux x64)
- [x] Followed conventional commit format with GPG signature

---
GitHub: https://github.com/NixOS/nixpkgs/pull/443207
base-commit: 5c1bfea7b062514efcfce86d2a2aecf9e9d135b9
