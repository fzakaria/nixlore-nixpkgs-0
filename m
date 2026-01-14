From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mockoon: 9.4.0 -> 9.5.0
Date: Wed, 14 Jan 2026 19:46:22 +0000
Message-ID: <480136.patch.e1a03a62b265@nixpkgs.nixlore.dev>
In-Reply-To: <480136@nixpkgs.nixlore.dev>
References: <480136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480136/commits/e1a03a62b265ef37527c1fd00edd7b2fc568275b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mockoon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
index 4bb7d5f50f25..2f8c17c04583 100644
--- a/pkgs/by-name/mo/mockoon/package.nix
+++ b/pkgs/by-name/mo/mockoon/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "mockoon";
-  version = "9.4.0";
+  version = "9.5.0";
 
   src = fetchurl {
     url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.x86_64.AppImage";
-    hash = "sha256-BnzeCJIuVvbrdS5X6Or2t2QjwE+S9/jZOfgsjbtBoZU=";
+    hash = "sha256-I+ilXk2WPZECz/jpxfrIokBgeh6bFFPJnLPwuy+CyvA=";
   };
 
   appimageContents = appimageTools.extractType2 {
