From: "xrtxn" <mihok.martin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpexs: 22.0.2 -> 24.0.1
Date: Wed, 17 Sep 2025 18:43:48 +0000
Message-ID: <443827.patch.524758f9af56@nixpkgs.nixlore.dev>
In-Reply-To: <443827@nixpkgs.nixlore.dev>
References: <443827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443827/commits/524758f9af560b1d545d7399c53cad89a965cbea
X-GitHub-Login: xrtxn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpexs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jp/jpexs/package.nix b/pkgs/by-name/jp/jpexs/package.nix
index 5a81f3d79daa..db95f37576f6 100644
--- a/pkgs/by-name/jp/jpexs/package.nix
+++ b/pkgs/by-name/jp/jpexs/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jpexs";
-  version = "22.0.2";
+  version = "24.0.1";
 
   src = fetchzip {
     url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip";
-    hash = "sha256-YgcUzJYGbC0KTfMg3eQFxQyyLtjmer3VkQmb6XrlCFY=";
+    hash = "sha256-ybtr7zUYBX2b/uWFkjzivB0AhIbtWPL32UORf/qdq5A=";
     stripRoot = false;
   };
 
