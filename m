From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.language-tool-python: 3.4.0 -> LanguageTool-6.8
Date: Sat, 30 May 2026 16:21:34 +0000
Message-ID: <526020.patch.3ed83db5a77b@nixpkgs.nixlore.dev>
In-Reply-To: <526020@nixpkgs.nixlore.dev>
References: <526020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526020/commits/3ed83db5a77b6be85620522931b97a488ab65cca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/language-tool-python/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/language-tool-python/default.nix b/pkgs/development/python-modules/language-tool-python/default.nix
index ebb339c71fe3..3ebae7c4b77d 100644
--- a/pkgs/development/python-modules/language-tool-python/default.nix
+++ b/pkgs/development/python-modules/language-tool-python/default.nix
@@ -11,7 +11,7 @@
 }:
 buildPythonPackage rec {
   pname = "language-tool-python";
-  version = "3.4.0";
+  version = "LanguageTool-6.8";
 
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "jxmorris12";
     repo = "language_tool_python";
     tag = version;
-    hash = "sha256-EX6O9bYJgrgvKkFDjq3A144iFkcwNPIvTTEIC9D9J6M=";
+    hash = "sha256-X6tp3f2DgsKv78BVL0cQrhZyew+YRfYiXLqQE+cCMtg=";
   };
 
   build-system = [ setuptools ];
