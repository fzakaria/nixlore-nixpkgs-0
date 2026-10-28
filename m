From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bumble: 0.0.234 -> 0.0.236
Date: Wed, 28 Oct 2026 04:56:59 +0000
Message-ID: <579927.patch.85ffd8294909@nixpkgs.nixlore.dev>
In-Reply-To: <579927@nixpkgs.nixlore.dev>
References: <579927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579927/commits/85ffd8294909b801f6a86fab283cadfeeb0ac9e0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/bumble/compare/v0.0.234...v0.0.236

Changelog: https://github.com/google/bumble/releases/tag/v0.0.236
---
 pkgs/development/python-modules/bumble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bumble/default.nix b/pkgs/development/python-modules/bumble/default.nix
index 6a27dedbd7a3..15179873d78b 100644
--- a/pkgs/development/python-modules/bumble/default.nix
+++ b/pkgs/development/python-modules/bumble/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "bumble";
-  version = "0.0.234";
+  version = "0.0.236";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "bumble";
     tag = "v${version}";
-    hash = "sha256-7GtmFpnaCSAXMc58X6NMTVzZWblAghKEs8x3nEPykNc=";
+    hash = "sha256-CHCzR22gxiWSePOlxwmuCo38t9FwYnz9h7MghnIHvsM=";
   };
 
   build-system = [
