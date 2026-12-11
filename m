From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: 16.1.5 -> 16.1.8
Date: Fri, 11 Dec 2026 07:05:00 +0000
Message-ID: <600645.patch.c593bb29ab10@nixpkgs.nixlore.dev>
In-Reply-To: <600645@nixpkgs.nixlore.dev>
References: <600645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600645/commits/c593bb29ab10d45bbe8ee097bfd64d49d331ea7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groonga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index ab5f081ef028..4a82ba19bd6e 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "groonga";
-  version = "16.1.5";
+  version = "16.1.8";
 
   src = fetchurl {
     url = "https://packages.groonga.org/source/groonga/groonga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-966EPoCuxKi4N0O1cMD4L/5Ek5QF2whD8G7NYZCAFHY=";
+    hash = "sha256-GqQmblSPuv1l1eSBtuU2dVye9IyPa27XJAGS7dAVoMs=";
   };
 
   patches = [
