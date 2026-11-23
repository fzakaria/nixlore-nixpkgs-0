From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libtorrent-rasterbar-1_2_x: disable auto updates
Date: Mon, 23 Nov 2026 16:21:20 +0000
Message-ID: <592180.patch.d47c11c508ab@nixpkgs.nixlore.dev>
In-Reply-To: <592180@nixpkgs.nixlore.dev>
References: <592180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592180/commits/d47c11c508ab3dcb82cd5ff9936050a16e3984dd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index 06549f87e611..b7eacc28849e 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -15,6 +15,7 @@
 }:
 
 let
+  # nixpkgs-update: no auto update
   version = "1.2.20";
 
   # Make sure we override python, so the correct version is chosen
