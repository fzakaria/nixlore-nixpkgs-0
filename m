From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trailbase: 0.35.7 -> 0.35.12
Date: Tue, 10 Nov 2026 16:51:03 +0000
Message-ID: <586251.patch.8978788ae79b@nixpkgs.nixlore.dev>
In-Reply-To: <586251@nixpkgs.nixlore.dev>
References: <586251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586251/commits/8978788ae79b4141095078dd98007b7032c24c12
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/trailbaseio/trailbase/releases/tag/v0.35.12
Diff: https://github.com/trailbaseio/trailbase/compare/v0.35.7...v0.35.12
---
 pkgs/by-name/tr/trailbase/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index f8a05e6d1d8c..6c93752ba725 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -27,7 +27,7 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trailbase";
-  version = "0.35.7";
+  version = "0.35.12";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "trailbaseio";
     repo = "trailbase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LMTL1pdfJIZ8yVeI4B2xQEK+id5jYT9NkvLYv1K2MaM=";
+    hash = "sha256-cWaFuB2PQTTAee36bLjl/BBkPhh/y7kYEMu8zfjWDeA=";
     fetchSubmodules = true;
     fetchTags = true; # required for `git describe`. implies `leaveDotGit`
     postFetch = ''
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "Some(\"$(cat describe.txt)\".to_string())"
   '';
 
-  cargoHash = "sha256-TbLbs/OLqy5lR0BowyKhRWoWIXCIXUw4nUf6oPF4OQc=";
+  cargoHash = "sha256-bAdKwkE2gEjd8JuOOZb46e9SvUjeXd72pn7B1BvPNXQ=";
 
   patches = [ ./skip-pnpm-install.patch ];
 
@@ -75,8 +75,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       pnpmWorkspaces
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-BYuL30m62vPoNdnJrsZxJK4G7+FlR/gsPSsxf9ZVsK8=";
+    fetcherVersion = 5;
+    hash = "sha256-I1fU+4z/2Q1rh4hCuXUru9ni0Only67f9WlstTqiF+0=";
   };
 
   # wasmtime's cargo-auditable build is broken:
