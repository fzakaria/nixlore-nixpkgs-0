From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openjk: 0-unstable-2025-10-09 -> 0-unstable-2026-09-29
Date: Sat, 10 Oct 2026 14:23:02 +0000
Message-ID: <572507.patch.d9419d98ec14@nixpkgs.nixlore.dev>
In-Reply-To: <572507@nixpkgs.nixlore.dev>
References: <572507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572507/commits/d9419d98ec14f293baa814d2504a3263485dce7f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjk/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
index 52b97d44885e..4cc805a3d349 100644
--- a/pkgs/by-name/op/openjk/package.nix
+++ b/pkgs/by-name/op/openjk/package.nix
@@ -45,13 +45,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "openjk";
-  version = "0-unstable-2025-10-09";
+  version = "0-unstable-2026-09-29";
 
   src = fetchFromGitHub {
     owner = "JACoders";
     repo = "OpenJK";
-    rev = "d1cb662f07dfa4c1999edfb5c1a86fd1c6285372";
-    hash = "sha256-XTGe/V4FnQSQA9fY6MmpECs1f2PPk+yTZkAL93UoH/I=";
+    rev = "260c59c2907187af555a676fe0cc798893bf7757";
+    hash = "sha256-hhktBFCJl4bwJ94XbuB/m+UUJo148fi8i8zYhu0jp7s=";
   };
 
   dontAddPrefix = true;
@@ -109,8 +109,8 @@ stdenv.mkDerivation {
         makeWrapper $jaPrefix/openjkded.* $openja/bin/openjkded --chdir "$jaPrefix"
         makeWrapper $joPrefix/openjo_sp.* $openjo/bin/josp --chdir "$joPrefix"
 
-        cp $src/shared/icons/OpenJK_Icon_128.png $openjo/share/icons/hicolor/128x128/apps
-        cp $src/shared/icons/OpenJK_Icon_128.png $openja/share/icons/hicolor/128x128/apps
+        cp $src/shared/icons/PNG/jo128.png $openjo/share/icons/hicolor/128x128/apps/OpenJK_Icon_128.png
+        cp $src/shared/icons/PNG/mp128.png $openja/share/icons/hicolor/128x128/apps/OpenJK_Icon_128.png
         ln -s ${jamp}/share/applications/* $openja/share/applications
         ln -s ${jasp}/share/applications/* $openja/share/applications
         ln -s ${josp}/share/applications/* $openjo/share/applications
