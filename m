From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opencode: 2.2.1 -> 2.2.5
Date: Sun, 01 Nov 2026 00:55:40 +0000
Message-ID: <581607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581607
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Version bump for opencode, 2.2.1 -> 2.2.5 (upstream: https://github.com/anomalyco/opencode).

Generated with `nix-update`; updated both the source hash and the `node_modules` fixed-output derivation hash.

###### Things done

- Built the package locally on x86_64-linux with `nix-build -A opencode`
- Verified `opencode --version` reports `2.2.5`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581607
base-commit: f201541449ed5d6d059c8a96fc039648c1747355
