From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-jsonschema: 0.39.0 -> 0.40.0
Date: Sat, 28 Nov 2026 14:55:01 +0000
Message-ID: <594595.patch.443e41705d05@nixpkgs.nixlore.dev>
In-Reply-To: <594595@nixpkgs.nixlore.dev>
References: <594595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594595/commits/443e41705d05e9bcb9d2118fa6f10861edbed138
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-jsonschema/check-jsonschema/compare/0.39.0...0.40.0

Changelog: https://github.com/python-jsonschema/check-jsonschema/blob/0.40.0/CHANGELOG.rst
---
 pkgs/by-name/ch/check-jsonschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/check-jsonschema/package.nix b/pkgs/by-name/ch/check-jsonschema/package.nix
index 1a983b5e18d3..0339ced5f673 100644
--- a/pkgs/by-name/ch/check-jsonschema/package.nix
+++ b/pkgs/by-name/ch/check-jsonschema/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "check-jsonschema";
-  version = "0.39.0";
+  version = "0.40.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-jsonschema";
     repo = "check-jsonschema";
     tag = finalAttrs.version;
-    hash = "sha256-sm/VOMLnlwUrHeil6FxWuU+aNLwxZGZ45FCp0e4/hHU=";
+    hash = "sha256-bgTG5/ywosQNECkDLEr9nGLGUiMZzVUgOR+URCipMBY=";
   };
 
   build-system = with python3Packages; [ flit-core ];
