From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pvlib: 0.14.0 -> 0.16.1
Date: Tue, 03 Mar 2026 21:16:23 +0000
Message-ID: <496340.patch.5bd41a359d33@nixpkgs.nixlore.dev>
In-Reply-To: <496340@nixpkgs.nixlore.dev>
References: <496340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496340/commits/5bd41a359d333c363097db992e2e00107a01b228
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pvlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pvlib/default.nix b/pkgs/development/python-modules/pvlib/default.nix
index ab989998dc1b..a4e2e6e26e7d 100644
--- a/pkgs/development/python-modules/pvlib/default.nix
+++ b/pkgs/development/python-modules/pvlib/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pvlib";
-  version = "0.14.0";
+  version = "0.16.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-nmpmhlJAzk4xy+nTYKKNbreVO6u2KsQDry+QrtFqRQk=";
+    hash = "sha256-WMQ1+TvlFrzt9T3DpJsgeengCvNz9cBSy3z40rlzzmI=";
   };
 
   build-system = [
