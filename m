From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.node-semver: 0.9.0 -> 0.9.1
Date: Fri, 26 Jun 2026 15:01:16 +0000
Message-ID: <535699.patch.6efc3c0b01ca@nixpkgs.nixlore.dev>
In-Reply-To: <535699@nixpkgs.nixlore.dev>
References: <535699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535699/commits/6efc3c0b01ca15fe89f416c8758ff9cd3ddaadb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/node-semver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/node-semver/default.nix b/pkgs/development/python-modules/node-semver/default.nix
index f10de9353862..a802c02e0ee9 100644
--- a/pkgs/development/python-modules/node-semver/default.nix
+++ b/pkgs/development/python-modules/node-semver/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "node-semver";
-  version = "0.9.0";
+  version = "0.9.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "podhmo";
     repo = "python-node-semver";
     tag = version;
-    hash = "sha256-Ncl+RUvy9G9lF3EzLz2HfiDB02tEgAlZ34Wbn4mlF6Y=";
+    hash = "sha256-akeFBF0za4DjcYfR4/M06D5M19o+4xqfyuG74FPSDBU=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
