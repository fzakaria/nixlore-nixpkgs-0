From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ppdeep: 20251115 -> 20260218
Date: Thu, 19 Feb 2026 10:03:15 +0000
Message-ID: <492034.patch.3fea8672778c@nixpkgs.nixlore.dev>
In-Reply-To: <492034@nixpkgs.nixlore.dev>
References: <492034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492034/commits/3fea8672778cb4aa7e40b0271ad326ca4c231caa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppdeep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ppdeep/default.nix b/pkgs/development/python-modules/ppdeep/default.nix
index 035e67afcd04..0622cb858e79 100644
--- a/pkgs/development/python-modules/ppdeep/default.nix
+++ b/pkgs/development/python-modules/ppdeep/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "ppdeep";
-  version = "20251115";
+  version = "20260218";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-xv21EXsO6/vpGhF7PIn03l0WGnoMGi0wI6BlpnZye3w=";
+    hash = "sha256-Jp9jwVhfWA6AFsMef3N/FDot34RA5bDK88oZLONTKis=";
   };
 
   build-system = [ setuptools ];
