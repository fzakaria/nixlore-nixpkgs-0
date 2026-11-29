From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyramid-jinja2: 2.10.1 -> 2.11
Date: Sun, 29 Nov 2026 17:22:39 +0000
Message-ID: <595139.patch.27224efd36f9@nixpkgs.nixlore.dev>
In-Reply-To: <595139@nixpkgs.nixlore.dev>
References: <595139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595139/commits/27224efd36f983a9d78d7a3133ecf9d5303ff46e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyramid-jinja2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyramid-jinja2/default.nix b/pkgs/development/python-modules/pyramid-jinja2/default.nix
index 710e7d6cb3c2..2cde9919948d 100644
--- a/pkgs/development/python-modules/pyramid-jinja2/default.nix
+++ b/pkgs/development/python-modules/pyramid-jinja2/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyramid-jinja2";
-  version = "2.10.1";
+  version = "2.11";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pyramid_jinja2";
     inherit (finalAttrs) version;
-    hash = "sha256-jFCMs1wTX5UUnKI2EQ+ciHU0NXV0DRbFy3OlDvHCFnc=";
+    hash = "sha256-hnire85s4LR8RwR2gKG2AAst5yA4lQt4yMUICGhtfRk=";
   };
 
   build-system = [ setuptools_80 ];
