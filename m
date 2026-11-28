From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siril: 1.4.4 -> 1.4.5
Date: Sat, 28 Nov 2026 22:58:08 +0000
Message-ID: <594767.patch.7017c88fd22f@nixpkgs.nixlore.dev>
In-Reply-To: <594767@nixpkgs.nixlore.dev>
References: <594767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594767/commits/7017c88fd22f1047c1bfb7812f0b2d1759d5cef8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siril/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index 52853929fddf..44780766864f 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -40,17 +40,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "siril";
-  version = "1.4.4";
+  version = "1.4.5";
 
   src = fetchFromGitLab {
     owner = "free-astro";
     repo = "siril";
     tag = finalAttrs.version;
-    hash = "sha256-UgG/efOMVeQJ1r219YOPkgkPqEdaXJquqXyWZW0oWgI=";
+    hash = "sha256-tPk1Dm545J2aAlAFwGtxLcAq0MsxJGCRBY2VaEh/1js=";
   };
 
   # needed for newer libxisf, can be removed with next version
-  patches = [ ./libxisf-compat.patch ];
+  patches = [  ];
 
   nativeBuildInputs = [
     meson
