From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibjpeg-libjpeg: 2.3.0 -> 2.4.0
Date: Sat, 14 Mar 2026 11:53:55 +0000
Message-ID: <499808.patch.cd7e95c2b1bd@nixpkgs.nixlore.dev>
In-Reply-To: <499808@nixpkgs.nixlore.dev>
References: <499808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499808/commits/cd7e95c2b1bdf49711e03e18b257587b4d0e7a0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
index 19dbbdfdedcc..f67253534b13 100644
--- a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
@@ -16,14 +16,14 @@
 let
   self = buildPythonPackage {
     pname = "pylibjpeg-libjpeg";
-    version = "2.3.0";
+    version = "2.4.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "pydicom";
       repo = "pylibjpeg-libjpeg";
       tag = "v${self.version}";
-      hash = "sha256-P01pofPLTOa5ynsCkLnxiMzVfCg4tbT+/CcpPTeSViw=";
+      hash = "sha256-e25xCw3KUrZmWSDUQI507n7kybuK0R+xPbJWzzEhZtQ=";
     };
 
     postPatch = ''
