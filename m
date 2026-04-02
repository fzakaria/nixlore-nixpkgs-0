From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setxkbmap: 1.3.4 -> 1.3.5
Date: Thu, 02 Apr 2026 10:41:17 +0000
Message-ID: <505980.patch.150b33830b1a@nixpkgs.nixlore.dev>
In-Reply-To: <505980@nixpkgs.nixlore.dev>
References: <505980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505980/commits/150b33830b1ad331fe44386eb747d2c8a26584b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setxkbmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/setxkbmap/package.nix b/pkgs/by-name/se/setxkbmap/package.nix
index 0b487e787508..2fc13b703422 100644
--- a/pkgs/by-name/se/setxkbmap/package.nix
+++ b/pkgs/by-name/se/setxkbmap/package.nix
@@ -14,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "setxkbmap";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "setxkbmap";
     tag = "setxkbmap-${finalAttrs.version}";
-    hash = "sha256-eEh1rifV+XY5RuKbA3Rgn9vmQPnyWvSae/m5lZA3FGE=";
+    hash = "sha256-KH9AHiPL6OqsYjRUga8pkzKee/sG3dwNF3e8VXMx6Es=";
   };
 
   strictDeps = true;
