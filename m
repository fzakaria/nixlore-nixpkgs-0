From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rhine: 0.4.1 -> 0.5.0
Date: Tue, 10 Nov 2026 00:24:34 +0000
Message-ID: <585802.patch.9ca9bf2b0f4f@nixpkgs.nixlore.dev>
In-Reply-To: <585802@nixpkgs.nixlore.dev>
References: <585802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585802/commits/9ca9bf2b0f4f7f8f7bf5e8b5103cca68634313a2
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhine/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
index de9f0cf0631e..9193f0e8a93e 100644
--- a/pkgs/by-name/rh/rhine/package.nix
+++ b/pkgs/by-name/rh/rhine/package.nix
@@ -11,7 +11,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  zig_0_16,
+  zig_0_17,
   withStripDebug ? true,
 }:
 
@@ -19,11 +19,11 @@ let
   inherit (lib.trivial)
     boolToString
     ;
-  zig = zig_0_16;
+  zig = zig_0_17;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rhine";
-  version = "0.4.1";
+  version = "0.5.0";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Sivecano";
     repo = "rhine";
     tag = finalAttrs.version;
-    hash = "sha256-wJPwooj1f1xb+DhnxaF6iDD9NASlgQZ1OPgrtCCXtoQ=";
+    hash = "sha256-BwNMQe6aVUmTyRzkAnwubgYmyXZksxJOjDrfew9xZXI=";
   };
 
   nativeBuildInputs = [
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-nePZDV4TnFdI20cvhmyRoNi4OG33f+bvRPOE1xbrG4E=";
+    hash = "sha256-ScevH+3LjMCuYZqwufO6+XdipkDB1WGNIUexUERSdqY=";
   };
 
   zigBuildFlags = [
