From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: 5.0.1 -> 4.5.6
Date: Tue, 03 Feb 2026 09:45:06 +0000
Message-ID: <486513.patch.1a7f90e02ccf@nixpkgs.nixlore.dev>
In-Reply-To: <486513@nixpkgs.nixlore.dev>
References: <486513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486513/commits/1a7f90e02ccfed918b5d46abbb86c2d009b86de8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 4c53c3a5afd0..dd6a2507c920 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -118,12 +118,12 @@ in
 
 stdenv'.mkDerivation (finalAttrs: {
   pname = "blender";
-  version = "5.0.1";
+  version = "4.5.6";
 
   src = fetchzip {
     name = "source";
     url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fNnQRfGfNc7rbk8npkcYtoAqRjJc6MaV4mqtSJxd0EM=";
+    hash = "sha256-kw0dlTX97LcrhgTG3CDBE74H5iPljM87X4zeWKLdetQ=";
   };
 
   # Minimal backport of hiprt 3.x support from https://projects.blender.org/blender/blender/pulls/144889
