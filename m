From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cardimpose: 0.2.2 -> 0.3.0
Date: Mon, 16 Nov 2026 16:34:48 +0000
Message-ID: <589086.patch.468599e077e4@nixpkgs.nixlore.dev>
In-Reply-To: <589086@nixpkgs.nixlore.dev>
References: <589086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589086/commits/468599e077e414f7731f3f0734c5d9e5874c2ba2
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cardimpose/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cardimpose/default.nix b/pkgs/development/python-modules/cardimpose/default.nix
index fd613553ecae..4ab084383a16 100644
--- a/pkgs/development/python-modules/cardimpose/default.nix
+++ b/pkgs/development/python-modules/cardimpose/default.nix
@@ -7,7 +7,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "cardimpose";
-  version = "0.2.2";
+  version = "0.3.0";
   pyproject = true;
 
   # Get source from Pypi as the GitHub repository doesn't have any version
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   # what the version should be.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-fMI2bvsHGYU7nZ9CdaUtWQkNj2MihMEcBCVy8VbE6F0=";
+    hash = "sha256-NVRk/sDCEeQYx4bwJ268w7oitq9y4FqOo1m1pzPRLiE=";
   };
 
   build-system = [ setuptools ];
