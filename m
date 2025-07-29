From: "Gareth-Rouse" <Gareth-Rouse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: 0.3.58 -> 0.3.80
Date: Tue, 29 Jul 2025 05:52:28 +0000
Message-ID: <429273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429273
X-GitHub-Login: Gareth-Rouse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Update opencode from 0.3.58 to 0.3.80
- Fix missing @octokit/rest and @octokit/graphql dependencies that were causing build failures
- Update all necessary hashes (source, vendor, node_modules)

## Changes
- Updated version and source hash
- Updated vendorHash for Go dependencies
- Added @octokit/rest and @octokit/graphql to package.json via patch
- Removed `--frozen-lockfile` flag to allow installing the new dependencies
- Updated node_modules hash for x86_64-linux

## Test plan
- [x] Built successfully on x86_64-linux
- [x] Binary runs and reports correct version (0.3.80)
- [ ] Needs testing on other platforms (darwin, aarch64)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429273
base-commit: 793af424c60e9e8f0b4a67134869f4a8c7fc93f2
