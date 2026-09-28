From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uiprotect: 16.14.1 -> 17.4.0
Date: Mon, 28 Sep 2026 06:03:08 +0000
Message-ID: <567747.patch.91b680cf4184@nixpkgs.nixlore.dev>
In-Reply-To: <567747@nixpkgs.nixlore.dev>
References: <567747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567747/commits/91b680cf41844861da824d255f7548e28de23108
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 49b54d3e2745..a1d7e8fdcb39 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uiprotect";
-  version = "16.14.1";
+  version = "17.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LY8q3SHImyo/T7jYNThg2aYUWzY2y24L8cy94ZDfvCc=";
+    hash = "sha256-HY4Cx8/WbVn9Aa9JVBfhlwli90lMUYiWJbE4hcE/h/I=";
   };
 
   build-system = [ poetry-core ];
