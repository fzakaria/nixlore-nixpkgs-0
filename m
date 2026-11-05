From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mergecal: 0.5.0 -> 0.6.1
Date: Thu, 05 Nov 2026 20:28:49 +0000
Message-ID: <583776.patch.6b8db5d11423@nixpkgs.nixlore.dev>
In-Reply-To: <583776@nixpkgs.nixlore.dev>
References: <583776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583776/commits/6b8db5d11423242578376279fb4b39edbee9fc46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mergecal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mergecal/default.nix b/pkgs/development/python-modules/mergecal/default.nix
index e8de357e0f30..44af0cae519a 100644
--- a/pkgs/development/python-modules/mergecal/default.nix
+++ b/pkgs/development/python-modules/mergecal/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "mergecal";
-  version = "0.5.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mergecal";
     repo = "python-mergecal";
     tag = "v${version}";
-    hash = "sha256-Je3gFREu97Ycofszhr6pKOCiK76oBuzb3ji4LAf5aE8=";
+    hash = "sha256-HWUZ9MJJMTqDzCJiqt/q7YXDM9Sp9i1qcdBxheZyfrg=";
   };
 
   build-system = [ setuptools ];
