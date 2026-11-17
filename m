From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.awkward: 2.14.0 -> 2.15.0
Date: Tue, 17 Nov 2026 09:57:34 +0000
Message-ID: <589434.patch.6a3332dbdf72@nixpkgs.nixlore.dev>
In-Reply-To: <589434@nixpkgs.nixlore.dev>
References: <589434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589434/commits/6a3332dbdf72862675f1274c3ff896174e1648e0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/awkward/compare/v2.14.0...v2.15.0

Changelog: https://github.com/scikit-hep/awkward/releases/tag/v2.15.0
---
 pkgs/development/python-modules/awkward/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index c79e30f21746..58d124fbabe8 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "awkward";
-  version = "2.14.0";
+  version = "2.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "awkward";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JZpOLkf5a/Kcp9+5QjVBexzKZCWtulixGB1VcttQKrc=";
+    hash = "sha256-+AicWJBm3doo5URxFkPfgDtPsi7/htWEJPK8JxzUEjg=";
   };
 
   build-system = [
