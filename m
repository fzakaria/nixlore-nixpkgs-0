From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/43] npq: 3.19.6 -> 3.27.5
Date: Thu, 26 Nov 2026 08:15:04 +0000
Message-ID: <593487.patch.f74c85379685@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/f74c85379685f2756c090dc5cfe1aaf5ad0dd6cc
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
index 4b61bbdba078..f98937e86c9e 100644
--- a/pkgs/by-name/np/npq/package.nix
+++ b/pkgs/by-name/np/npq/package.nix
@@ -9,13 +9,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "npq";
-  version = "3.19.6";
+  version = "3.27.5";
 
   src = fetchFromGitHub {
     owner = "lirantal";
     repo = "npq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UCxo43RAJNH/60gDX99BPSCchvTb2wAJNcMXbQkROII=";
+    hash = "sha256-BAjPRkjKYy8PIZ+wNnlbLMMNUL1hb9ucQfhgandrfro=";
   };
 
   topPackagesFile = fetchurl {
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
 
   stdenv = stdenvNoCC;
 
-  npmDepsHash = "sha256-vSj1aGxFL9l14eiJN1j8RvkMOpb+6KflhAX0BZ1znuw=";
+  npmDepsHash = "sha256-kmSfsBoULFrqiscamBk30UhNWVWtSXJM6kcGfxEVwNY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
