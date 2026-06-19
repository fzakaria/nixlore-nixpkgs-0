From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mawk: 1.3.4-20240819 -> 1.3.4-20260302
Date: Fri, 19 Jun 2026 19:26:37 +0000
Message-ID: <533402.patch.372d21a85b91@nixpkgs.nixlore.dev>
In-Reply-To: <533402@nixpkgs.nixlore.dev>
References: <533402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533402/commits/372d21a85b91881328c1db91cfe9d5149df8fe12
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://invisible-island.net/mawk/CHANGES
---
 pkgs/by-name/ma/mawk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mawk/package.nix b/pkgs/by-name/ma/mawk/package.nix
index 7de0684d118c..9e20c9afc723 100644
--- a/pkgs/by-name/ma/mawk/package.nix
+++ b/pkgs/by-name/ma/mawk/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mawk";
-  version = "1.3.4-20240819";
+  version = "1.3.4-20260302";
 
   src = fetchurl {
     urls = [
       "https://invisible-mirror.net/archives/mawk/mawk-${finalAttrs.version}.tgz"
       "https://invisible-island.net/archives/mawk/mawk-${finalAttrs.version}.tgz"
     ];
-    hash = "sha256-bh/ejuetilwVOCMWhj/WtMbSP6t4HdWrAXf/o+6arlw=";
+    hash = "sha256-4sCKd9CoSgH5vkVNHKOHLU8QP5raaD0HUZiwxullYz0=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
