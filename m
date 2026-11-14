From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arf: 0.7.0 -> 0.7.1
Date: Sat, 14 Nov 2026 21:34:04 +0000
Message-ID: <588361.patch.67c24ec2b15d@nixpkgs.nixlore.dev>
In-Reply-To: <588361@nixpkgs.nixlore.dev>
References: <588361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588361/commits/67c24ec2b15d0f9b432f3b4f79beaeb4f27ea50e
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eitsupi/arf/releases/tag/v0.7.1
---
 pkgs/by-name/ar/arf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
index e5419d4c5be1..022140492e06 100644
--- a/pkgs/by-name/ar/arf/package.nix
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arf";
-  version = "0.7.0";
+  version = "0.7.1";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "eitsupi";
     repo = "arf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aBQ5LDrw0rYV8A2zWb+d75QvxNKvkwuFXF0MnNx7wi0=";
+    hash = "sha256-hjBkxz88scra3eO5kH3aCykcRqmrxz4+mQMpYrdrqA4=";
   };
 
-  cargoHash = "sha256-G9njgL/jcCrT1bLOQL+owcgkQpdsMSfA+aD26Og9O1Y=";
+  cargoHash = "sha256-nG3IJuR7OuVgQ4PaclNhWFWesVtwdUTK1rBJMIE0lf0=";
 
   # Some tests spawn `/usr/bin/env` to relaunch arf with modified environment,
   # which does not exist inside the build sandbox.
