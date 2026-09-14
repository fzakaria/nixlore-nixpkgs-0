From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyradiomics: 3.1.0 -> 3.1.1a3
Date: Mon, 14 Sep 2026 07:59:45 +0000
Message-ID: <563127.patch.0666482e3e7f@nixpkgs.nixlore.dev>
In-Reply-To: <563127@nixpkgs.nixlore.dev>
References: <563127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563127/commits/0666482e3e7fc11217ec6f1d3532492d85fe2a5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyradiomics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyradiomics/default.nix b/pkgs/development/python-modules/pyradiomics/default.nix
index b598eb58d11b..ecbfd60db484 100644
--- a/pkgs/development/python-modules/pyradiomics/default.nix
+++ b/pkgs/development/python-modules/pyradiomics/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pyradiomics";
-  version = "3.1.0";
+  version = "3.1.1a3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AIM-Harvard";
     repo = "pyradiomics";
     tag = "v${version}";
-    hash = "sha256-/qFNN63Bbq4DUZDPmwUGj1z5pY3ujsbqFJpVXbO+b8E=";
+    hash = "sha256-o+bwgS668cGUZKDLjyeqTzYc01EFGkg36t1sTDZn5rI=";
     name = "pyradiomics";
   };
 
