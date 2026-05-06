From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lasuite-meet: 1.14.0 -> 1.15.0
Date: Wed, 06 May 2026 17:30:43 +0000
Message-ID: <517379.patch.a468b2f41b49@nixpkgs.nixlore.dev>
In-Reply-To: <517379@nixpkgs.nixlore.dev>
References: <517379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517379/commits/a468b2f41b495ae7b2335b86ada9027e0e735f9a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/suitenumerique/meet/blob/v1.15.0/CHANGELOG.md
---
 pkgs/by-name/la/lasuite-meet/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index 217e45eeb123..9cb9fa7e723c 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -13,14 +13,14 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "lasuite-meet";
-  version = "1.14.0";
+  version = "1.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "meet";
     tag = "v${version}";
-    hash = "sha256-baQVCnkEv5aUy4mKdiscPiiEvwYPfezF03i1HPX64oA=";
+    hash = "sha256-18DcrrEvqWR6caEVZYxQlSnKcxItEpNE+bMhtS4Aa0M=";
   };
 
   sourceRoot = "source/src/backend";
@@ -116,6 +116,8 @@ python.pkgs.buildPythonApplication rec {
     login-and-create-room = nixosTests.lasuite-meet;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Open source alternative to Google Meet and Zoom powered by LiveKit: HD video calls, screen sharing, and chat features. Built with Django and React";
     homepage = "https://github.com/suitenumerique/meet";
