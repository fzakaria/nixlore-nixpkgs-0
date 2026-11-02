From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.etils: 1.14.0 -> 1.15.0
Date: Mon, 02 Nov 2026 20:00:00 +0000
Message-ID: <582385.patch.5aa2d55f8338@nixpkgs.nixlore.dev>
In-Reply-To: <582385@nixpkgs.nixlore.dev>
References: <582385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582385/commits/5aa2d55f83386aba39637b300c3c72c7b3710a22
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/etils/compare/v1.14.0...v1.15.0

Changelog: https://github.com/google/etils/blob/v1.15.0/CHANGELOG.md
---
 pkgs/development/python-modules/etils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
index 6fd09b101690..e2b8e82ee4ec 100644
--- a/pkgs/development/python-modules/etils/default.nix
+++ b/pkgs/development/python-modules/etils/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "etils";
-  version = "1.14.0";
+  version = "1.15.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google";
     repo = "etils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gjWA+y1dXihmOBzCxfgUZJLvtSHzpRLQIhNxzk+y11M=";
+    hash = "sha256-TjIjswW+r5LCjv6mzLngKrAXm2uq1Scbus3Rdu/n7MU=";
   };
 
   build-system = [ flit-core ];
