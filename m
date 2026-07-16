From: "nara csutora" <numi@nara.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golink: 1.0.0 -> 1.0.0-unstable-2026-07-03
Date: Thu, 16 Jul 2026 18:05:43 +0000
Message-ID: <542670.patch.74260d7c6790@nixpkgs.nixlore.dev>
In-Reply-To: <542670@nixpkgs.nixlore.dev>
References: <542670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542670/commits/74260d7c67902a3a405300def90fc09bfc36ccab
X-GitHub-Login: csutora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the v1.0.0 tag is stuck on tailscale v1.78 (main has v1.96), which current headscale rejects (minimum client version v1.80), so golink from nixpkgs silently fails to join headscale tailnets, while appearing healthy. upstream develops on main and has not tagged since 2025-01. added an update script so the package tracks main going forward.

Assisted-by: Claude Code (claude-fable-5)
---
[nixlore: this commit changes 53484 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/74260d7c67902a3a405300def90fc09bfc36ccab.patch
