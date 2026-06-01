From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.txtorcon: 24.8.0 -> 26.6.0
Date: Mon, 01 Jun 2026 16:26:36 +0000
Message-ID: <526773.patch.a5abba83e98d@nixpkgs.nixlore.dev>
In-Reply-To: <526773@nixpkgs.nixlore.dev>
References: <526773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526773/commits/a5abba83e98d632cbe50259c95d8704cf2f4ca9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtorcon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
index e8e23cd236ba..ab843692ac90 100644
--- a/pkgs/development/python-modules/txtorcon/default.nix
+++ b/pkgs/development/python-modules/txtorcon/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "txtorcon";
-  version = "24.8.0";
+  version = "26.6.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vv4ZE42cjFMHtu5tT+RG0MIB/9HMQErrJl7ZAwmXitA=";
+    hash = "sha256-BAjwY6n8uN9Snayle7c3PqD1tOuv/NUQN1S3xWF3P2g=";
   };
 
   build-system = [ setuptools ];
