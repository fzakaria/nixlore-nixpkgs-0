From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lastversion: 3.6.17 -> 3.6.19
Date: Sun, 04 Oct 2026 00:56:39 +0000
Message-ID: <570009.patch.7cde2f5c596d@nixpkgs.nixlore.dev>
In-Reply-To: <570009@nixpkgs.nixlore.dev>
References: <570009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570009/commits/7cde2f5c596d0fe682ddfd054c107fa03c435350
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lastversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
index e743c32040d1..a1974ecfbdeb 100644
--- a/pkgs/development/python-modules/lastversion/default.nix
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "lastversion";
-  version = "3.6.17";
+  version = "3.6.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvershinin";
     repo = "lastversion";
     tag = "v${version}";
-    hash = "sha256-cDTxcnvAdH28wAOEBnk5zLS3QMr0O3r9/DFtubh0RBk=";
+    hash = "sha256-yANRwqrD9GVTBvvgj5i9VTmUOubQvMFVHF3s/Oci64A=";
   };
 
   build-system = [ setuptools ];
