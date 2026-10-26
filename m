From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flax: 0.12.10 -> 0.12.12
Date: Mon, 26 Oct 2026 23:55:54 +0000
Message-ID: <579442.patch.6ae848324656@nixpkgs.nixlore.dev>
In-Reply-To: <579442@nixpkgs.nixlore.dev>
References: <579442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579442/commits/6ae84832465694ffcddd216cb229ef3d443f3b7e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/flax/compare/v0.12.10...v0.12.12

Changelog: https://github.com/google/flax/releases/tag/v0.12.12
---
 pkgs/development/python-modules/flax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 84ca27eb7623..d5a73c4ccde6 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flax";
-  version = "0.12.10";
+  version = "0.12.12";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google";
     repo = "flax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cgtRncxqT6ZKBUR3NpN08+c7zddxU3EoeIF5Xt9omc0=";
+    hash = "sha256-ERyzGKGu/8Cj5pPwiRatNOACPfwDiwjeqnBWkcnLD4k=";
   };
 
   build-system = [
