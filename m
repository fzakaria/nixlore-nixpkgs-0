From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.uiprotect: 16.1.0 -> 16.6.1
Date: Mon, 31 Aug 2026 19:57:40 +0000
Message-ID: <558520.patch.ad25397624db@nixpkgs.nixlore.dev>
In-Reply-To: <558520@nixpkgs.nixlore.dev>
References: <558520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558520/commits/ad25397624db225fb24b20f6cf556d1200fbef8a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uilibs/uiprotect/blob/v16.6.1/CHANGELOG.md
---
 pkgs/development/python-modules/uiprotect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 5e612704d9aa..e9a495d42778 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uiprotect";
-  version = "16.1.0";
+  version = "16.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4og+ymKQJdD+X51IY7NsUps1OqF9u0X19dgLcv9KTPQ=";
+    hash = "sha256-3qtQ0CB76oameWXrp2QflY4LYwpZs6pJplPAJxcz0GE=";
   };
 
   build-system = [ poetry-core ];
