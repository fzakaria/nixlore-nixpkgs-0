From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlfluff: 4.3.0 -> 4.4.0
Date: Wed, 07 Oct 2026 16:14:48 +0000
Message-ID: <571394.patch.0b3bd92d352c@nixpkgs.nixlore.dev>
In-Reply-To: <571394@nixpkgs.nixlore.dev>
References: <571394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571394/commits/0b3bd92d352c76c59802a948d3b1342e2e1e22e7
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlfluff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlfluff/package.nix b/pkgs/by-name/sq/sqlfluff/package.nix
index 6ac1fecc1a02..842824c6b688 100644
--- a/pkgs/by-name/sq/sqlfluff/package.nix
+++ b/pkgs/by-name/sq/sqlfluff/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sqlfluff";
-  version = "4.3.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sqlfluff";
     repo = "sqlfluff";
     tag = finalAttrs.version;
-    hash = "sha256-2fxHSwKDsup+WRBQW9lSqWPWIxLHSXHsNdMsXdBIvlQ=";
+    hash = "sha256-Z58+idvOCmNMgfrMnd3wjudDb7BseOZk4ismbwXD57E=";
   };
 
   pythonRelaxDeps = [ "click" ];
