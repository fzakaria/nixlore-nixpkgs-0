From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxv: 0.7.0 -> 0.7.1
Date: Tue, 04 Aug 2026 19:58:44 +0000
Message-ID: <549272.patch.140db3ae2c81@nixpkgs.nixlore.dev>
In-Reply-To: <549272@nixpkgs.nixlore.dev>
References: <549272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549272/commits/140db3ae2c818657b6df487babe2c10338b40659
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/utensils/nxv/compare/v0.7.0...v0.7.1
Changelog: https://github.com/utensils/nxv/blob/v0.7.1/CHANGELOG.md

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/nx/nxv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nx/nxv/package.nix b/pkgs/by-name/nx/nxv/package.nix
index a9daa1fac9a1..038d39ddae5c 100644
--- a/pkgs/by-name/nx/nxv/package.nix
+++ b/pkgs/by-name/nx/nxv/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nxv";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "utensils";
     repo = "nxv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tjVhLHn2FH4QQ5ynLEiB2nJTmpu4viho2Sf+mc7YWX8=";
+    hash = "sha256-CkwOJaOumxBx5kGOfkEHDmEBxrTzGXVNKJdZld3uxdA=";
   };
 
-  cargoHash = "sha256-Gx45+hiRByQc/OcHlJ7L4G+xh/IZHWipslQ3Xv5+fHE=";
+  cargoHash = "sha256-itYpea4CBSGVdzFiRtA1Yib3U2mFyMmo/P9jicrJCrc=";
 
   # Tests use mockito which needs to bind to localhost
   __darwinAllowLocalNetworking = true;
