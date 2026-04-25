From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] zammad: remove yarn2nix from update script
Date: Sat, 25 Apr 2026 22:19:17 +0000
Message-ID: <513497.patch.27398c2c3e05@nixpkgs.nixlore.dev>
In-Reply-To: <513497@nixpkgs.nixlore.dev>
References: <513497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513497/commits/27398c2c3e05206410f246410161f095b0566c91
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be unused, I ran this update script without it and encountered
no errors.
---
 pkgs/by-name/za/zammad/update.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/za/zammad/update.nix b/pkgs/by-name/za/zammad/update.nix
index fbda85611b4b..df5f16e1997e 100644
--- a/pkgs/by-name/za/zammad/update.nix
+++ b/pkgs/by-name/za/zammad/update.nix
@@ -8,7 +8,6 @@
   jq,
   nix-prefetch-github,
   yarn,
-  yarn2nix,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -29,7 +28,6 @@ stdenvNoCC.mkDerivation rec {
     jq
     nix-prefetch-github
     yarn
-    yarn2nix
   ];
 
   meta = {
