From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc-menu-generator: 0.2.0-unstable-2026-10-29 -> 0.2.0-unstable-2026-11-06
Date: Wed, 11 Nov 2026 06:56:31 +0000
Message-ID: <586583.patch.962e4a2fc832@nixpkgs.nixlore.dev>
In-Reply-To: <586583@nixpkgs.nixlore.dev>
References: <586583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586583/commits/962e4a2fc8320e49b8d3828e519c160c01a06a26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-menu-generator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/labwc-menu-generator/package.nix b/pkgs/by-name/la/labwc-menu-generator/package.nix
index 1dcefc9d59b5..2cf42250fe28 100644
--- a/pkgs/by-name/la/labwc-menu-generator/package.nix
+++ b/pkgs/by-name/la/labwc-menu-generator/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc-menu-generator";
-  version = "0.2.0-unstable-2026-10-29";
+  version = "0.2.0-unstable-2026-11-06";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc-menu-generator";
-    rev = "b0a574016b7dd07bb9f07f9e94d20859bd472418";
-    hash = "sha256-bYAjYUAujyCjHhcczd7dE+Xfdrnw14Vh/ekgQ8PTs78=";
+    rev = "adfb28da7b10f28aec0c92c4c8cc2780f2915d4d";
+    hash = "sha256-FqHeVVBRWQvSR0obWuXi4a6tf3ZzvywiRMXGFDVQT9Q=";
   };
 
   nativeBuildInputs = [
