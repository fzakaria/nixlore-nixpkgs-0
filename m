From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ase: 3.29.0 -> 3.30.0
Date: Mon, 07 Dec 2026 08:37:43 +0000
Message-ID: <598656.patch.a5d05d7a867a@nixpkgs.nixlore.dev>
In-Reply-To: <598656@nixpkgs.nixlore.dev>
References: <598656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598656/commits/a5d05d7a867a32b7cf6748a70cf01c16192725f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
index ad2617bfbf34..0c8678de5350 100644
--- a/pkgs/development/python-modules/ase/default.nix
+++ b/pkgs/development/python-modules/ase/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "ase";
-  version = "3.29.0";
+  version = "3.30.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ase";
     repo = "ase";
     tag = version;
-    hash = "sha256-hMeGeQFoC+eWfHkJize21IdxLKAR7Oc0Txwg2BQIvWg=";
+    hash = "sha256-CEVWkNS30j8UNzDUKMsWqxGmu2F13BfkfjPsHDsfjAA=";
   };
 
   build-system = [ setuptools ];
