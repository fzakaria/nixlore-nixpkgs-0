From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmd: 7.28.0 -> 7.30.0
Date: Wed, 11 Nov 2026 00:48:17 +0000
Message-ID: <586505.patch.2d735a8ecf91@nixpkgs.nixlore.dev>
In-Reply-To: <586505@nixpkgs.nixlore.dev>
References: <586505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586505/commits/2d735a8ecf914f6fe1f7c7e0b6baa4e6e38df95b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pm/pmd/package.nix b/pkgs/by-name/pm/pmd/package.nix
index ec3b63eb3b92..1af7332386ee 100644
--- a/pkgs/by-name/pm/pmd/package.nix
+++ b/pkgs/by-name/pm/pmd/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pmd";
-  version = "7.28.0";
+  version = "7.30.0";
 
   src = fetchurl {
     url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${finalAttrs.version}/pmd-dist-${finalAttrs.version}-bin.zip";
-    hash = "sha256-+XS6Vx97wBxz//4Rut4l+8H0OGmPnpwA5Bbo1l6fusI=";
+    hash = "sha256-FPvzTby1HoleJ8M4mM1tfp0CixzCKuI6XosQD3U4RG4=";
   };
 
   nativeBuildInputs = [
