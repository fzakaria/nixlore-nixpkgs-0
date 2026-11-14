From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayle: 0.7.0 -> 0.7.1
Date: Sat, 14 Nov 2026 22:52:14 +0000
Message-ID: <588384.patch.04e8d9287bd7@nixpkgs.nixlore.dev>
In-Reply-To: <588384@nixpkgs.nixlore.dev>
References: <588384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588384/commits/04e8d9287bd740c68dafdfc17048c48ef03a233e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d16b006892ebbe571353f303c25d12bdf2e830d1)
---
 pkgs/by-name/wa/wayle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
index ea294aeccc77..fef56ba95d14 100644
--- a/pkgs/by-name/wa/wayle/package.nix
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -21,7 +21,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayle";
-  version = "0.7.0";
+  version = "0.7.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,10 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "wayle-rs";
     repo = "wayle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3JtLRuXXhOTf8mAcNZipYgBi9h+mncyKoz7MqdfnT2U=";
+    hash = "sha256-XToa3/hr8T1bZ/tnhZzOJhyjg1QIUSlSdZjHptIlM24=";
   };
 
-  cargoHash = "sha256-RuRoLOGdbbsExsQSnpFS82f7UP0fryORkBmRZfrJ6vk=";
+  cargoHash = "sha256-LypA6UCeG1afofYxqomMiY9uYOPFmA4A/EaJY1m/Bf4=";
 
   nativeBuildInputs = [
     copyDesktopItems
