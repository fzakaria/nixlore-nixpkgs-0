From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zentra: 0.15.3 -> 0.16.0
Date: Sun, 15 Nov 2026 01:51:50 +0000
Message-ID: <588430.patch.cca903732f07@nixpkgs.nixlore.dev>
In-Reply-To: <588430@nixpkgs.nixlore.dev>
References: <588430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588430/commits/cca903732f073da434193164bbb315b0e5b0388b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/johannus22/zentra/compare/v0.15.3...v0.16.0

Changelog: https://github.com/johannus22/zentra/releases/tag/v0.16.0
---
 pkgs/by-name/ze/zentra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zentra/package.nix b/pkgs/by-name/ze/zentra/package.nix
index 5ee2e1e1f7ce..f3fcc89e82ab 100644
--- a/pkgs/by-name/ze/zentra/package.nix
+++ b/pkgs/by-name/ze/zentra/package.nix
@@ -14,17 +14,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zentra";
-  version = "0.15.3";
+  version = "0.16.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "johannus22";
     repo = "zentra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yVQmpFYNE/AQ9uETRfmHA3b19TEf7+gxGM4yQBfGisc=";
+    hash = "sha256-W4gKg91pVMHHiJiorpNwojhfwSO652eGzAYcn1bojHI=";
   };
 
-  cargoHash = "sha256-0q2aWcwBiGNormTaT0KfsfN1xI1+8SmnBO8HLjj4vAc=";
+  cargoHash = "sha256-nWw0Llc8+lomBMKcf0MJ86ASqHpmIfXdWTKSAtL6K/A=";
 
   nativeBuildInputs = [
     gitMinimal
