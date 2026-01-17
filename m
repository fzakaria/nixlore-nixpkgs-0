From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/65] python3Packages.markups: remove superfluous pythonOlder
Date: Sat, 17 Jan 2026 15:55:50 +0000
Message-ID: <481065.patch.d4a7b5c38d4b@nixpkgs.nixlore.dev>
In-Reply-To: <481065@nixpkgs.nixlore.dev>
References: <481065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481065/commits/d4a7b5c38d4b77a55f80de5e5bfa72e567f1477c
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/markups/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/markups/default.nix b/pkgs/development/python-modules/markups/default.nix
index 5e4573cc152a..18766012b963 100644
--- a/pkgs/development/python-modules/markups/default.nix
+++ b/pkgs/development/python-modules/markups/default.nix
@@ -3,12 +3,10 @@
   buildPythonPackage,
   docutils,
   fetchFromGitHub,
-  importlib-metadata,
   markdown,
   pygments,
   pytestCheckHook,
   python-markdown-math,
-  pythonOlder,
   pyyaml,
   setuptools,
   textile,
@@ -35,8 +33,7 @@ buildPythonPackage rec {
     python-markdown-math
     pyyaml
     textile
-  ]
-  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
