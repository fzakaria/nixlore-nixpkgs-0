From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nchat:_5.19.18_=E2=86=92_5.20.39?=
Date: Sat, 05 Dec 2026 16:53:16 +0000
Message-ID: <598018.patch.dedc4348a6af@nixpkgs.nixlore.dev>
In-Reply-To: <598018@nixpkgs.nixlore.dev>
References: <598018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598018/commits/dedc4348a6afa63becb5410ae0f720da49f3452a
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nchat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
index 1c4b71154a49..bc24c48cb542 100644
--- a/pkgs/by-name/nc/nchat/package.nix
+++ b/pkgs/by-name/nc/nchat/package.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "5.19.18";
+  version = "5.20.39";
 
   src = fetchFromGitHub {
     owner = "d99kris";
     repo = "nchat";
     tag = "v${version}";
-    hash = "sha256-wEdFMR9I7W80MHWg9knzPKKpVIrjWgvWIsMnXcArSEA=";
+    hash = "sha256-WLNvqmH5VpZJYnMtUPOUdPUGcXnHT6UtBQdnntZIe8I=";
   };
 
   libcgowm = buildGoModule {
@@ -31,7 +31,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}/lib/wmchat/go";
-    vendorHash = "sha256-aQbmdHGPl1N8cD6delqn5O//4jjkBWy5QLj9v3dmsDo=";
+    vendorHash = "sha256-g5rmgic3QwPBUcg9T9TzGMwilDn5cPms6jAej8y+V3s=";
 
     buildPhase = ''
       runHook preBuild
