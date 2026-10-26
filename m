From: "Dmitry Skibitsky" <dmitryskibitsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.14.1 -> 0.14.2
Date: Mon, 26 Oct 2026 14:29:25 +0000
Message-ID: <579246.patch.ab725efe238a@nixpkgs.nixlore.dev>
In-Reply-To: <579246@nixpkgs.nixlore.dev>
References: <579246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579246/commits/ab725efe238a662154c2138598ee4bec36f47ac0
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crmne/spotifast/releases/tag/v0.14.2

Assisted-by: Claude Sonnet 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/sp/spotifast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index 3a1f1fc186ba..65c3d42b08c7 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -38,7 +38,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "spotifast";
-  version = "0.14.1";
+  version = "0.14.2";
 
   __structuredAttrs = true;
 
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage rec {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${version}";
-    hash = "sha256-RYeHaD3c5UfkF3f7dsfMlyKNL4u2CPBO2Zxq0bUg5x0=";
+    hash = "sha256-LdhBPj7ZrXXMvQpM/DqYH5m7zH7duTZ/tZbHO3XI5CQ=";
   };
 
-  cargoHash = "sha256-olyivbujtAcdAoJwBPIeW7OxpRABH11Fc0aqHtezz4I=";
+  cargoHash = "sha256-q6wmUeh102dRN4yIwPogq726Zx4AcefUT4lDiqhSnMU=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
