From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-25.05] ci: replace nix_2_24 with nix_2_28
Date: Fri, 29 Aug 2025 13:55:09 +0000
Message-ID: <438271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438271
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
Backport of CI-related changes from #437039 to release-25.05

This is a partial backport containing only the CI testing changes that update the tested nix versions from nix_2_24 to nix_2_28.

## Original PR
- #437039: Nix 2.24 removal

## Changes
- Updated `ci/default.nix` to test nix_2_28 instead of nix_2_24
- Updated `lib/tests/release.nix` to use nix_2_28 in nixVersions list

---
GitHub: https://github.com/NixOS/nixpkgs/pull/438271
base-commit: d9f38d9fc5ef8461cce4c5b376fa55961c988e44
