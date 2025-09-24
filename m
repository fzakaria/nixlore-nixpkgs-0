From: "FlameFlag" <57304299+FlameFlag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alt-tab-macos: 7.29.0 -> 7.30.0
Date: Wed, 24 Sep 2025 20:48:51 +0000
Message-ID: <445879.patch.b33fee1b6e3f@nixpkgs.nixlore.dev>
In-Reply-To: <445879@nixpkgs.nixlore.dev>
References: <445879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445879/commits/b33fee1b6e3fb314e656453bb359a1bcd4d5327b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lwouis/alt-tab-macos/releases/tag/v7.30.0
Diff: https://github.com/lwouis/alt-tab-macos/compare/v7.29.0...v7.30.0
(cherry picked from commit 0c4a0fbaf4e537e46dfb1c8fd0513bd3ac143aca)
---
 pkgs/by-name/al/alt-tab-macos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
index d7417806ebc4..a1aa20b7f136 100644
--- a/pkgs/by-name/al/alt-tab-macos/package.nix
+++ b/pkgs/by-name/al/alt-tab-macos/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alt-tab-macos";
-  version = "7.29.0";
+  version = "7.30.0";
 
   src = fetchurl {
     url = "https://github.com/lwouis/alt-tab-macos/releases/download/v${finalAttrs.version}/AltTab-${finalAttrs.version}.zip";
-    hash = "sha256-XrxL4T50irSanXd5vU020dwZCGiJIQdUw8dTYSmrGjI=";
+    hash = "sha256-SWPPUzJQCHb0QaUM17WRLNS8ZjvQlUDhkQGT9Os3PEE=";
   };
 
   sourceRoot = ".";
