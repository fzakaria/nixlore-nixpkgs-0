From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytimeparse: 1.1.9 -> 1.1.10
Date: Wed, 11 Nov 2026 00:18:42 +0000
Message-ID: <586492.patch.3c55607b0848@nixpkgs.nixlore.dev>
In-Reply-To: <586492@nixpkgs.nixlore.dev>
References: <586492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586492/commits/3c55607b0848184ccf4a71b84b75fb1f69f196c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wroberts/pytimeparse/releases/tag/1.1.10
---
 pkgs/development/python-modules/pytimeparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytimeparse/default.nix b/pkgs/development/python-modules/pytimeparse/default.nix
index 83bdf3c863f9..f210bc38b791 100644
--- a/pkgs/development/python-modules/pytimeparse/default.nix
+++ b/pkgs/development/python-modules/pytimeparse/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytimeparse";
-  version = "1.1.9";
+  version = "1.1.10";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-HxwL7c++SBt498sR26fYEDlFWvi6AU6vxt8GDJwKsVY=";
+    hash = "sha256-7PDuYTpyywsdPVQEvTmKZCZldvw2zPMUkXivby7G9zY=";
   };
 
   build-system = [ setuptools ];
