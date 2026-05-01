From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.indevolt-api: fix hash
Date: Fri, 01 May 2026 15:41:19 +0000
Message-ID: <515508.patch.c4acc7f8443b@nixpkgs.nixlore.dev>
In-Reply-To: <515508@nixpkgs.nixlore.dev>
References: <515508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515508/commits/c4acc7f8443b1b8338cec1844aac3531a28c9ed7
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Xirt/indevolt-api/compare/7e31683dd6f8e33929725769fe1ce77b40a1874f...bdd833bbe14786e9de8e35bc45e2cdefff61204f
---
 pkgs/development/python-modules/indevolt-api/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/indevolt-api/default.nix b/pkgs/development/python-modules/indevolt-api/default.nix
index d247d6e600bd..e7d58bb2ba09 100644
--- a/pkgs/development/python-modules/indevolt-api/default.nix
+++ b/pkgs/development/python-modules/indevolt-api/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  wheel,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -16,7 +15,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Xirt";
     repo = "indevolt-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WcTfEsf6ypMdutY3Ab5WavNRYGiWtUehzlrNO7z8jgk=";
+    hash = "sha256-VoRRP00nhexkfowT2dOUOMUPiTevwb8rGIWg2pv8woU=";
   };
 
   build-system = [ setuptools ];
