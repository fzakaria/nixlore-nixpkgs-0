From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdeltachat: 2.67.0 -> 2.68.0
Date: Thu, 05 Nov 2026 19:20:19 +0000
Message-ID: <583750.patch.aedd72a4d8fd@nixpkgs.nixlore.dev>
In-Reply-To: <583750@nixpkgs.nixlore.dev>
References: <583750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583750/commits/aedd72a4d8fd397dedd6921b8dc85d2c147ff422
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chatmail/core/compare/v2.67.0...v2.68.0

Changelog: https://github.com/chatmail/core/blob/v2.68.0/CHANGELOG.md
---
 pkgs/by-name/li/libdeltachat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdeltachat/package.nix b/pkgs/by-name/li/libdeltachat/package.nix
index 93d471947c71..1b6f8ce655c7 100644
--- a/pkgs/by-name/li/libdeltachat/package.nix
+++ b/pkgs/by-name/li/libdeltachat/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdeltachat";
-  version = "2.67.0";
+  version = "2.68.0";
 
   src = fetchFromGitHub {
     owner = "chatmail";
     repo = "core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VCdZE47kkq96y69CwMIm2JqmD1bzyWuyrKcpCZaVXZY=";
+    hash = "sha256-bAPLRX4OrcfiUT5YH1RiwzF0KIXP0XZEw+rsLzU7hmk=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "chatmail-core";
     inherit (finalAttrs) version src;
-    hash = "sha256-N4m1C9wDvQDXtbAyiVBNUdWVhBwsYBchigVa/yrgYng=";
+    hash = "sha256-CETBLNo6aDITHqmec+sFAqyF1g89v+qchRTlhBIdX5I=";
   };
 
   nativeBuildInputs = [
