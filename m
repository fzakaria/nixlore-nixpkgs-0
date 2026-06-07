From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette-wtf: 0.4.5 -> 0.5.0
Date: Sun, 07 Jun 2026 11:57:28 +0000
Message-ID: <529113.patch.92c065f658d5@nixpkgs.nixlore.dev>
In-Reply-To: <529113@nixpkgs.nixlore.dev>
References: <529113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529113/commits/92c065f658d521e39840d4c99efea8b9eb702098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlette-wtf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-wtf/default.nix b/pkgs/development/python-modules/starlette-wtf/default.nix
index 52f07c7a667c..53c51797421f 100644
--- a/pkgs/development/python-modules/starlette-wtf/default.nix
+++ b/pkgs/development/python-modules/starlette-wtf/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "starlette-wtf";
-  version = "0.4.5";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "muicss";
     repo = "starlette-wtf";
     tag = version;
-    hash = "sha256-88zU2NAsdty2OhHauwQ5+6LazuRDYPoqN9IIipI1t2Q=";
+    hash = "sha256-IVkDD3da7fjQmjXKY0HL2Br8ARHFDf854AkTNQ+Nr7A=";
   };
 
   nativeBuildInputs = [ setuptools ];
