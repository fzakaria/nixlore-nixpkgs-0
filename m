From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badness: 0.16.0 -> 0.17.0
Date: Sun, 23 Aug 2026 03:12:37 +0000
Message-ID: <555597.patch.f6491c8efd22@nixpkgs.nixlore.dev>
In-Reply-To: <555597@nixpkgs.nixlore.dev>
References: <555597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555597/commits/f6491c8efd227e3ed2c2cae2612047a2f67a3102
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/badness/package.nix b/pkgs/by-name/ba/badness/package.nix
index 605bd7eb33e6..41852a4f8c4f 100644
--- a/pkgs/by-name/ba/badness/package.nix
+++ b/pkgs/by-name/ba/badness/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "badness";
-  version = "0.16.0";
+  version = "0.17.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jolars";
     repo = "badness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3aGxmn7H+OHJbjsLn3P6FxkXYGSe5xJoRGw/pkkQApM=";
+    hash = "sha256-kAL1bps2LZnpk6dAtAGMw4TNmgBCa848TrYCGTYIBGU=";
   };
 
-  cargoHash = "sha256-S0npMUULDwkMgl8z8W8vunL+E9ZMlfQk5P/8f3bgo0Y=";
+  cargoHash = "sha256-Hkm8DI9ryL6yRa7Jg6vomr2jwQwO4Vsz4rURqCVOgkA=";
 
   nativeBuildInputs = [
     installShellFiles
