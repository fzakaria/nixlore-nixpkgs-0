From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libpysal: 4.15.0 -> 4.15.1
Date: Sun, 01 Nov 2026 17:51:56 +0000
Message-ID: <581854.patch.351f9b0d0d55@nixpkgs.nixlore.dev>
In-Reply-To: <581854@nixpkgs.nixlore.dev>
References: <581854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581854/commits/351f9b0d0d5588fcde9929410492d7b884efd1e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libpysal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libpysal/default.nix b/pkgs/development/python-modules/libpysal/default.nix
index 3c0174f4ccbd..81f78180b2d4 100644
--- a/pkgs/development/python-modules/libpysal/default.nix
+++ b/pkgs/development/python-modules/libpysal/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "libpysal";
-  version = "4.15.0";
+  version = "4.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pysal";
     repo = "libpysal";
     tag = "v${version}";
-    hash = "sha256-ltDrTbx4Z0ZVZHg+v45ETgMGHLDeEX71Qpbe2NykxKw=";
+    hash = "sha256-Xmvd3mEPHFvo7eHIsHanuTGfOBDKr+vxfJjNxFaSnVU=";
   };
 
   build-system = [ setuptools-scm ];
