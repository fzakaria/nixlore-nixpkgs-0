From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdo: 2.5.1 -> 2.6.0
Date: Wed, 25 Mar 2026 15:59:47 +0000
Message-ID: <503418.patch.510109d2b32f@nixpkgs.nixlore.dev>
In-Reply-To: <503418@nixpkgs.nixlore.dev>
References: <503418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503418/commits/510109d2b32f0c01a9545a52dcbd7f2f322f05db
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cd/cdo/package.nix b/pkgs/by-name/cd/cdo/package.nix
index 992e8e141062..1290dbc7ded4 100644
--- a/pkgs/by-name/cd/cdo/package.nix
+++ b/pkgs/by-name/cd/cdo/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdo";
-  version = "2.5.1";
+  version = "2.6.0";
 
   src = fetchurl {
     url = "https://code.mpimet.mpg.de/attachments/download/29864/cdo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QYv5HoZMv+VHw8jhUNMUGc+nFefTRVCMVZGxq9pUV9E=";
+    hash = "sha256-dS1c2m+j/bigTc6havWRjl+fVGV9ml0uNa409XVcMdg=";
   };
 
   # Dependencies
