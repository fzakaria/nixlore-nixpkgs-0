From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.radio-beam: 0.3.9 -> 0.3.10
Date: Fri, 04 Sep 2026 09:33:57 +0000
Message-ID: <559836.patch.484edf86d7db@nixpkgs.nixlore.dev>
In-Reply-To: <559836@nixpkgs.nixlore.dev>
References: <559836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559836/commits/484edf86d7dba2030d6ddba6c3ff2f97f030e898
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radio-beam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/radio-beam/default.nix b/pkgs/development/python-modules/radio-beam/default.nix
index 9ad35951491c..2944dbcc34ef 100644
--- a/pkgs/development/python-modules/radio-beam/default.nix
+++ b/pkgs/development/python-modules/radio-beam/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "radio-beam";
-  version = "0.3.9";
+  version = "0.3.10";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "radio_beam"; # Tarball was uploaded with an underscore in this version
-    hash = "sha256-m1/qe8ybJlQyE3hGM7MugWMMnAhVB3t6v0tGz42E5kQ=";
+    hash = "sha256-0iFPtfQEAW6K3N+R/DovVWvXeepPnzi4crC+cStHJ2o=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
