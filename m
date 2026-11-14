From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nethack-3d: init at 1.6.2
Date: Sat, 14 Nov 2026 00:08:24 +0000
Message-ID: <587902.patch.ddc740d27233@nixpkgs.nixlore.dev>
In-Reply-To: <587902@nixpkgs.nixlore.dev>
References: <587902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587902/commits/ddc740d27233e35a9a0a55c1966f5c36afbea3a3
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream package-lock.json was incomplete, vendoring a copy that has
`resolved` URLs.

Assisted-by: albedo:openai-codex/gpt-6-luna
---
 pkgs/by-name/ne/nethack-3d/package-lock.json | 9428 ++++++++++++++++++
 pkgs/by-name/ne/nethack-3d/package.nix       |   77 +
 2 files changed, 9505 insertions(+)
 create mode 100644 pkgs/by-name/ne/nethack-3d/package-lock.json
 create mode 100644 pkgs/by-name/ne/nethack-3d/package.nix

[nixlore: this patch is 342480 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ne/nethack-3d/package-lock.json b/pkgs/by-name/ne/nethack-3d/package-lock.json
diff --git a/pkgs/by-name/ne/nethack-3d/package.nix b/pkgs/by-name/ne/nethack-3d/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ddc740d27233e35a9a0a55c1966f5c36afbea3a3.patch
