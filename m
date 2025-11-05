From: "Disyer" <daniel@tohka.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpexs: 22.0.2 -> 24.1.0
Date: Wed, 05 Nov 2025 22:02:47 +0000
Message-ID: <458960.patch.693e8a778130@nixpkgs.nixlore.dev>
In-Reply-To: <458960@nixpkgs.nixlore.dev>
References: <458960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458960/commits/693e8a778130956cd38823368a524c9c82417941
X-GitHub-Login: darktohka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpexs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jp/jpexs/package.nix b/pkgs/by-name/jp/jpexs/package.nix
index 5a81f3d79daa..5146f27d3be8 100644
--- a/pkgs/by-name/jp/jpexs/package.nix
+++ b/pkgs/by-name/jp/jpexs/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "jpexs";
-  version = "22.0.2";
+  version = "24.1.0";
 
   src = fetchzip {
     url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip";
-    hash = "sha256-YgcUzJYGbC0KTfMg3eQFxQyyLtjmer3VkQmb6XrlCFY=";
+    hash = "sha256-k6cnyiRyU4B5UdsVnY9LpzTO/o7Q9/aRS0Il2jV4PQ0=";
     stripRoot = false;
   };
 
