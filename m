From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-menu-generator: 0.2.0-unstable-2026-11-06 -> 0.2.2-unstable-2026-11-15
Date: Mon, 23 Nov 2026 09:05:25 +0000
Message-ID: <592028.patch.551df1afc89e@nixpkgs.nixlore.dev>
In-Reply-To: <592028@nixpkgs.nixlore.dev>
References: <592028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592028/commits/551df1afc89e971aaedf5ac35418bcdc24a40500
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-menu-generator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-menu-generator/package.nix b/pkgs/by-name/la/labwc-menu-generator/package.nix
index 2cf42250fe28..12208ce3267a 100644
--- a/pkgs/by-name/la/labwc-menu-generator/package.nix
+++ b/pkgs/by-name/la/labwc-menu-generator/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-menu-generator";
-  version = "0.2.0-unstable-2026-11-06";
+  version = "0.2.2-unstable-2026-11-15";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-menu-generator";
-    rev = "adfb28da7b10f28aec0c92c4c8cc2780f2915d4d";
-    hash = "sha256-FqHeVVBRWQvSR0obWuXi4a6tf3ZzvywiRMXGFDVQT9Q=";
+    rev = "2c1eef1a1650df4c65b76d2bc70a26e7d69b6160";
+    hash = "sha256-1eW/Y6dcGDBls7mYN7n36qa0msje7DfrctcyjAFiCls=";
   };
 
   nativeBuildInputs = [
