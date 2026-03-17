From: "kallevmercury" <kallevmercury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] betterleaks: init at 1.1.1
Date: Tue, 17 Mar 2026 23:38:22 +0000
Message-ID: <500863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500863
X-GitHub-Login: kallevmercury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [betterleaks](https://github.com/betterleaks/betterleaks), a secrets scanner that detects passwords, API keys, and tokens in git repositories and files. It is a drop-in replacement for gitleaks, built by the same authors with improved performance and additional detection features.

## Things done

- [x] Built on platform(s)
  - [x] `aarch64-darwin`
- [x] Tested basic functionality of binary
- [x] `meta.mainProgram` is set
- [x] `passthru.updateScript` is set to `nix-update-script`
- [x] `doInstallCheck = true` with `versionCheckHook`

## Notes

- Uses `subPackages = ["."]` to avoid building an unrelated `config` utility from the source tree (same issue applies to gitleaks).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500863
base-commit: e3d5a294be94e735b18d63ca8ec07f053b9c77ba
