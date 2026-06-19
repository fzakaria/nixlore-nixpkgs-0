From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pycrdt-store: 0.1.4 -> 0.1.5
Date: Fri, 19 Jun 2026 06:26:37 +0000
Message-ID: <533199.patch.085db106a634@nixpkgs.nixlore.dev>
In-Reply-To: <533199@nixpkgs.nixlore.dev>
References: <533199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533199/commits/085db106a63464c18da1b321d0545719c29d4355
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/y-crdt/pycrdt-store/compare/0.1.4...0.1.5

Changelog: https://github.com/y-crdt/pycrdt-store/blob/0.1.5/CHANGELOG.md
---
 pkgs/development/python-modules/pycrdt-store/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-store/default.nix b/pkgs/development/python-modules/pycrdt-store/default.nix
index 5b016b74758e..c29309599d88 100644
--- a/pkgs/development/python-modules/pycrdt-store/default.nix
+++ b/pkgs/development/python-modules/pycrdt-store/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycrdt-store";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "y-crdt";
     repo = "pycrdt-store";
     tag = finalAttrs.version;
-    hash = "sha256-njahh5wbUGYkXh/ibZYH+2gmvqegaD8LwlhNDpYFTcM=";
+    hash = "sha256-ggfk9MT/thBKHStToYwSDT4+ZL7mqveg9XDEXLAViU8=";
   };
 
   build-system = [
