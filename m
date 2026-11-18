From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.imagecorruprions: remove unneeded disable of `doCheck`
Date: Wed, 18 Nov 2026 12:18:38 +0000
Message-ID: <589905.patch.485e10552387@nixpkgs.nixlore.dev>
In-Reply-To: <589905@nixpkgs.nixlore.dev>
References: <589905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589905/commits/485e105523870b25ed652de16004477992d2d345
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imagecorruptions/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/imagecorruptions/default.nix b/pkgs/development/python-modules/imagecorruptions/default.nix
index 362e2fbb69e5..4857c1d53d00 100644
--- a/pkgs/development/python-modules/imagecorruptions/default.nix
+++ b/pkgs/development/python-modules/imagecorruptions/default.nix
@@ -28,7 +28,6 @@ buildPythonPackage (finalAttr: {
     opencv-python
   ];
 
-  doCheck = false;
   pythonImportsCheck = [ "imagecorruptions" ];
 
   meta = {
