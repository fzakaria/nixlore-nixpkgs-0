From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxv: 0.6.0 -> 0.7.0
Date: Sun, 02 Aug 2026 22:32:55 +0000
Message-ID: <548600.patch.3a45f7b02cf5@nixpkgs.nixlore.dev>
In-Reply-To: <548600@nixpkgs.nixlore.dev>
References: <548600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548600/commits/3a45f7b02cf5a168dff8226916655d1cc2d6723b
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/utensils/nxv/compare/v0.6.0...v0.7.0
Changelog: https://github.com/utensils/nxv/blob/v0.7.0/CHANGELOG.md

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/nx/nxv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nx/nxv/package.nix b/pkgs/by-name/nx/nxv/package.nix
index af4ed4d0ad6e..a9daa1fac9a1 100644
--- a/pkgs/by-name/nx/nxv/package.nix
+++ b/pkgs/by-name/nx/nxv/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nxv";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "utensils";
     repo = "nxv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ym30QiImry+3Io933SFQw5q6Lyl5p8nuidQhrXHSv54=";
+    hash = "sha256-tjVhLHn2FH4QQ5ynLEiB2nJTmpu4viho2Sf+mc7YWX8=";
   };
 
-  cargoHash = "sha256-syAlYsXPxMUIyPNankujiVD3lXaAgGmr5v585ysxIWI=";
+  cargoHash = "sha256-Gx45+hiRByQc/OcHlJ7L4G+xh/IZHWipslQ3Xv5+fHE=";
 
   # Tests use mockito which needs to bind to localhost
   __darwinAllowLocalNetworking = true;
