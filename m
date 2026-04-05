From: "Ture Bentzin" <ture.bentzin@alumni.fh-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scala-next: 3.8.2 -> 3.8.3
Date: Sun, 05 Apr 2026 09:39:04 +0000
Message-ID: <506907.patch.087ba5bfea29@nixpkgs.nixlore.dev>
In-Reply-To: <506907@nixpkgs.nixlore.dev>
References: <506907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506907/commits/087ba5bfea298323360c75e480934a01413e462f
X-GitHub-Login: TureBentzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scala-next/package.nix    | 4 ++--
 pkgs/development/compilers/scala/bare.nix | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scala-next/package.nix b/pkgs/by-name/sc/scala-next/package.nix
index 513edd6d4922..f3e754caf68b 100644
--- a/pkgs/by-name/sc/scala-next/package.nix
+++ b/pkgs/by-name/sc/scala-next/package.nix
@@ -1,10 +1,10 @@
 { scala, fetchurl }:
 
 scala.bare.overrideAttrs (oldAttrs: {
-  version = "3.8.2";
+  version = "3.8.3";
   pname = "scala-next";
   src = fetchurl {
     inherit (oldAttrs.src) url;
-    hash = "sha256-gnNWp4pw09eS8ad+EJzD+j6pRrjSaEi7JF8nW+Uv144=";
+    hash = "sha256-/2LoJ+seoXgT2X5f1eDSaQEQeHFz/h4eQ9na3MNUL6c=";
   };
 })
diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
index ea09ea8340e3..ac8ac8723079 100644
--- a/pkgs/development/compilers/scala/bare.nix
+++ b/pkgs/development/compilers/scala/bare.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       natsukagami
       hamzaremmal
       dottybot
+      turebentzin
     ];
   };
 })
