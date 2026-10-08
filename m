From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitg: 44 -> 50
Date: Thu, 08 Oct 2026 23:20:02 +0000
Message-ID: <571918.patch.f66f89bf2625@nixpkgs.nixlore.dev>
In-Reply-To: <571918@nixpkgs.nixlore.dev>
References: <571918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571918/commits/f66f89bf26250b08b6833422fabe659990ff3da2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitg/package.nix b/pkgs/by-name/gi/gitg/package.nix
index 63ef74da77a5..52214c8a2154 100644
--- a/pkgs/by-name/gi/gitg/package.nix
+++ b/pkgs/by-name/gi/gitg/package.nix
@@ -32,11 +32,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitg";
-  version = "44";
+  version = "50";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gitg/${lib.versions.majorMinor finalAttrs.version}/gitg-${finalAttrs.version}.tar.xz";
-    hash = "sha256-NCoxaE2rlnHNNBvT485mWtzuBGDCoIHdxJPNvAMTJTA=";
+    hash = "sha256-MxIWqGkgzU6KubADbmPOyz4aHRFixhqjG9aSTphagVQ=";
   };
 
   patches = [
