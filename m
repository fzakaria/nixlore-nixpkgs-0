From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytimeparse: 1.1.9 -> 1.1.10
Date: Thu, 22 Oct 2026 05:25:22 +0000
Message-ID: <577190.patch.08c42b058464@nixpkgs.nixlore.dev>
In-Reply-To: <577190@nixpkgs.nixlore.dev>
References: <577190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577190/commits/08c42b0584648125a3005c7090382716dd5b2bc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
