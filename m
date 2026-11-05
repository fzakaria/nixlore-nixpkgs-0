From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk_6_0: 2.54.1 -> 2.54.2
Date: Thu, 05 Nov 2026 15:14:13 +0000
Message-ID: <583655.patch.fa587d0b8a62@nixpkgs.nixlore.dev>
In-Reply-To: <583655@nixpkgs.nixlore.dev>
References: <583655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583655/commits/fa587d0b8a62f230848afb64a231cc9b28d47a5c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/WebKit/WebKit/compare/webkitgtk-2.54.1...webkitgtk-2.54.2

(cherry picked from commit 512527cdaf7eab2f9e4c5e6e3935c1648d156621)
---
 pkgs/development/libraries/webkitgtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index feaaf66568fd..3fe7b2521339 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -88,7 +88,7 @@ in
 # https://webkitgtk.org/2024/10/04/webkitgtk-2.46.html recommends building with clang.
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "webkitgtk";
-  version = "2.54.1";
+  version = "2.54.2";
   name = "webkitgtk-${finalAttrs.version}+abi=${abiVersion}";
 
   outputs = [
@@ -103,7 +103,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/webkitgtk-${finalAttrs.version}.tar.xz";
-    hash = "sha256-6gu7AtvbxZaHSk5601tmZFs+CiMr0OQIHeXtkusKOX0=";
+    hash = "sha256-p2NFs5G+9iEftats+rLoayhdGM2hfLua3llfElK4YGU=";
   };
 
   patches = lib.optionals clangStdenv.hostPlatform.isLinux [
