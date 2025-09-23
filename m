From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/99] python3Packages.plone-testing: 9.0.3 -> 9.0.7
Date: Tue, 23 Sep 2025 10:22:08 +0000
Message-ID: <445493.patch.1460603fb520@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/1460603fb520c8b4ef45a118e1e1d8360e77bc68
X-GitHub-Login: edejong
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
