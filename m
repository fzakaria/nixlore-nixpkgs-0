From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vigil: pin to zig 0.15.2
Date: Sat, 04 Apr 2026 15:13:21 +0000
Message-ID: <506654.patch.d41a63ef56e1@nixpkgs.nixlore.dev>
In-Reply-To: <506654@nixpkgs.nixlore.dev>
References: <506654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506654/commits/d41a63ef56e18850b3732df53b853d35750662f6
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vigil/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vigil/package.nix b/pkgs/by-name/vi/vigil/package.nix
index 6e2cfc549b7a..c6b10a259ed7 100644
--- a/pkgs/by-name/vi/vigil/package.nix
+++ b/pkgs/by-name/vi/vigil/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig,
+  zig_0_15,
   callPackage,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontSetZigDefaultFlags = true;
 
   nativeBuildInputs = [
-    zig
+    zig_0_15
   ];
 
   meta = {
@@ -42,6 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ daru-san ];
     mainProgram = "vigil";
-    inherit (zig.meta) platforms;
+    inherit (zig_0_15.meta) platforms;
   };
 })
