From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plone-testing: 9.0.3 -> 9.0.7
Date: Fri, 29 Aug 2025 23:52:52 +0000
Message-ID: <438439.patch.d81853cb58db@nixpkgs.nixlore.dev>
In-Reply-To: <438439@nixpkgs.nixlore.dev>
References: <438439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438439/commits/d81853cb58dbf30fb9ee5edcf150d5a2c710a52c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plone-testing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plone-testing/default.nix b/pkgs/development/python-modules/plone-testing/default.nix
index 85d9be0ef40b..75b1b83e77c5 100644
--- a/pkgs/development/python-modules/plone-testing/default.nix
+++ b/pkgs/development/python-modules/plone-testing/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "plone-testing";
-  version = "9.0.3";
+  version = "9.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "plone";
     repo = "plone.testing";
     tag = version;
-    hash = "sha256-EjKKwLUBhzjtk3stHkdUDsteXQGJcrwdu9EEA4FFK1w=";
+    hash = "sha256-5DaN0o/EaWwdMvmLW12zdNXJ3p6dowALJ10zrhUT3dA=";
   };
 
   build-system = [ setuptools ];
