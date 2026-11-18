From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.imagecorruprions: add missing dep
Date: Wed, 18 Nov 2026 12:18:39 +0000
Message-ID: <589905.patch.4e5a33879776@nixpkgs.nixlore.dev>
In-Reply-To: <589905@nixpkgs.nixlore.dev>
References: <589905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589905/commits/4e5a3387977648328184b3f5f5ab8f1920a866f4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imagecorruptions/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/imagecorruptions/default.nix b/pkgs/development/python-modules/imagecorruptions/default.nix
index 4857c1d53d00..a0e2f9a1aa8f 100644
--- a/pkgs/development/python-modules/imagecorruptions/default.nix
+++ b/pkgs/development/python-modules/imagecorruptions/default.nix
@@ -6,6 +6,7 @@
   scikit-image,
   lib,
   opencv-python,
+  standard-pkg-resources,
 }:
 
 buildPythonPackage (finalAttr: {
@@ -26,6 +27,7 @@ buildPythonPackage (finalAttr: {
     numpy
     scikit-image
     opencv-python
+    standard-pkg-resources
   ];
 
   pythonImportsCheck = [ "imagecorruptions" ];
