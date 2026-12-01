From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netgen-vlsi: 1.5.331 -> 1.5.334
Date: Tue, 01 Dec 2026 01:01:28 +0000
Message-ID: <595892.patch.615e3b535ccd@nixpkgs.nixlore.dev>
In-Reply-To: <595892@nixpkgs.nixlore.dev>
References: <595892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595892/commits/615e3b535ccdd8d26000513ef089281d786b454f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
index 0f691d6ab622..09acecfb3f97 100644
--- a/pkgs/by-name/ne/netgen-vlsi/package.nix
+++ b/pkgs/by-name/ne/netgen-vlsi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netgen";
-  version = "1.5.331";
+  version = "1.5.334";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "netgen";
     tag = finalAttrs.version;
-    hash = "sha256-nCPTvAU6LJy5XxKYxws9DAHEZ3OeWhmOVcyvDEfZjJ0=";
+    hash = "sha256-TA2RlLC1AHciZXn16r4RTwH8EDq7jlx5ZklcO6bWTF4=";
   };
 
   strictDeps = true;
