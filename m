From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/43] python3Packages.jsonschema-specifications: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:28:04 +0000
Message-ID: <481332.patch.c12e158c615f@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/c12e158c615faa4862fe548f3e7159f4c24f999f
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonschema-specifications/default.nix     | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-specifications/default.nix b/pkgs/development/python-modules/jsonschema-specifications/default.nix
index 288229dbaf5e..74af572a77d5 100644
--- a/pkgs/development/python-modules/jsonschema-specifications/default.nix
+++ b/pkgs/development/python-modules/jsonschema-specifications/default.nix
@@ -4,9 +4,7 @@
   fetchPypi,
   hatch-vcs,
   hatchling,
-  importlib-resources,
   pytestCheckHook,
-  pythonOlder,
   referencing,
 }:
 
@@ -28,8 +26,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     referencing
-  ]
-  ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
