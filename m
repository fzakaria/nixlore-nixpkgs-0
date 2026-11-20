From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arf: 0.7.1 -> 0.7.2
Date: Fri, 20 Nov 2026 14:34:12 +0000
Message-ID: <590883.patch.b6892d82ba0f@nixpkgs.nixlore.dev>
In-Reply-To: <590883@nixpkgs.nixlore.dev>
References: <590883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590883/commits/b6892d82ba0feea1ace70ea52af365049678b6b3
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eitsupi/arf/releases/tag/v0.7.2
---
 pkgs/by-name/ar/arf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
index 022140492e06..6ca92605ce97 100644
--- a/pkgs/by-name/ar/arf/package.nix
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arf";
-  version = "0.7.1";
+  version = "0.7.2";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "eitsupi";
     repo = "arf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hjBkxz88scra3eO5kH3aCykcRqmrxz4+mQMpYrdrqA4=";
+    hash = "sha256-zrS9CabsxCBRHGW/DscM8T+0yYRcIAQDSuDc+sbxiB0=";
   };
 
-  cargoHash = "sha256-nG3IJuR7OuVgQ4PaclNhWFWesVtwdUTK1rBJMIE0lf0=";
+  cargoHash = "sha256-ZF1MbluiYu4X3q2HRCcqS40fJiJjU3nlP/EFjSVH41g=";
 
   # Some tests spawn `/usr/bin/env` to relaunch arf with modified environment,
   # which does not exist inside the build sandbox.
