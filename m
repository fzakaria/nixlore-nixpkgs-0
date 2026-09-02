From: "duncannah" <38371914+duncannah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpexs: 24.1.0 -> 26.2.1
Date: Wed, 02 Sep 2026 14:45:47 +0000
Message-ID: <559176.patch.79954e66ce00@nixpkgs.nixlore.dev>
In-Reply-To: <559176@nixpkgs.nixlore.dev>
References: <559176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559176/commits/79954e66ce00e58b529f01b74c6e58a2a482be83
X-GitHub-Login: duncannah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpexs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jp/jpexs/package.nix b/pkgs/by-name/jp/jpexs/package.nix
index 110aad4b2086..3a497d601d8e 100644
--- a/pkgs/by-name/jp/jpexs/package.nix
+++ b/pkgs/by-name/jp/jpexs/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jpexs";
-  version = "24.1.0";
+  version = "26.2.1";
 
   src = fetchzip {
     url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${finalAttrs.version}/ffdec_${finalAttrs.version}.zip";
-    hash = "sha256-k6cnyiRyU4B5UdsVnY9LpzTO/o7Q9/aRS0Il2jV4PQ0=";
+    hash = "sha256-ReHYd+50dkDO/KcTDpFglm4FtJtt3EPfF4mDjaFZjb8=";
     stripRoot = false;
   };
 
