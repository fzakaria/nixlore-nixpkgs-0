From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaneuraou: 8.60 -> 9.01
Date: Fri, 07 Nov 2025 04:37:42 +0000
Message-ID: <459361.patch.fcacfd0484bb@nixpkgs.nixlore.dev>
In-Reply-To: <459361@nixpkgs.nixlore.dev>
References: <459361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459361/commits/fcacfd0484bbc9e7363c5c4d62fe6c13f42159c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaneuraou/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yaneuraou/package.nix b/pkgs/by-name/ya/yaneuraou/package.nix
index f0f8280db1be..644b503fad90 100644
--- a/pkgs/by-name/ya/yaneuraou/package.nix
+++ b/pkgs/by-name/ya/yaneuraou/package.nix
@@ -43,13 +43,13 @@
 #   with clangStdenv.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "yaneuraou";
-  version = "8.60";
+  version = "9.01";
 
   src = fetchFromGitHub {
     owner = "yaneurao";
     repo = "YaneuraOu";
     tag = "v${finalAttrs.version}git";
-    hash = "sha256-1awnGCGIdeMAqAd0TWgoJr5spJo2mFBWdR3iMc2i4OM=";
+    hash = "sha256-uhr3jS+ttN5pF1zZpHq2xWy3sdMV19eRUhuj2uPspak=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/source";
