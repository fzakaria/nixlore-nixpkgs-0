From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jan: update repo url
Date: Thu, 18 Dec 2025 21:19:15 +0000
Message-ID: <472180.patch.2d5f9b1cd318@nixpkgs.nixlore.dev>
In-Reply-To: <472180@nixpkgs.nixlore.dev>
References: <472180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472180/commits/2d5f9b1cd318edbfa74e889f9f8d57e625e1a58c
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index a0f1a65d20dd..492abd69447b 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -11,7 +11,7 @@ let
   pname = "Jan";
   version = "0.7.5";
   src = fetchurl {
-    url = "https://github.com/menloresearch/jan/releases/download/v${version}/jan_${version}_amd64.AppImage";
+    url = "https://github.com/janhq/jan/releases/download/v${version}/jan_${version}_amd64.AppImage";
     hash = "sha256-RIEBpeogNIDPMpoY5Gk8q4+t7jxcWJEZLPqJHWyaVk4=";
   };
 
@@ -32,9 +32,9 @@ appimageTools.wrapType2 {
     ];
 
   meta = {
-    changelog = "https://github.com/menloresearch/jan/releases/tag/v${version}";
+    changelog = "https://github.com/janhq/jan/releases/tag/v${version}";
     description = "Jan is an open source alternative to ChatGPT that runs 100% offline on your computer";
-    homepage = "https://github.com/menloresearch/jan";
+    homepage = "https://github.com/janhq/jan";
     license = lib.licenses.agpl3Plus;
     mainProgram = "Jan";
     maintainers = [ ];
