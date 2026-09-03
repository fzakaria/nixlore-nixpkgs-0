From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aquosctl: migrate to Codeberg
Date: Thu, 03 Sep 2026 08:57:52 +0000
Message-ID: <559443.patch.dfa6b41c5ac4@nixpkgs.nixlore.dev>
In-Reply-To: <559443@nixpkgs.nixlore.dev>
References: <559443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559443/commits/dfa6b41c5ac45778e546966cdf932715af90bac1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved from GitHub to Codeberg.
---
 pkgs/by-name/aq/aquosctl/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aq/aquosctl/package.nix b/pkgs/by-name/aq/aquosctl/package.nix
index 72b83aa21b2d..e83cba74806c 100644
--- a/pkgs/by-name/aq/aquosctl/package.nix
+++ b/pkgs/by-name/aq/aquosctl/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitea,
 }:
 
 let
@@ -11,7 +11,8 @@ stdenv.mkDerivation {
   inherit pname;
   version = "0-unstable-2014-04-06";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "jdwhite";
     repo = "aquosctl";
     rev = "b5e48d9ef848188b97dfb24bfcc99d5196cab5f6";
@@ -26,7 +27,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Sharp Aquos television RS-232 control application";
-    homepage = "https://github.com/jdwhite/aquosctl";
+    homepage = "https://codeberg.org/jdwhite/aquosctl";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
     platforms = lib.platforms.linux;
