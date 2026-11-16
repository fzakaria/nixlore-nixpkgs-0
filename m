From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iocsearcher: 3.1.1 -> 3.1.3
Date: Mon, 16 Nov 2026 02:35:44 +0000
Message-ID: <588856.patch.65b116a73a56@nixpkgs.nixlore.dev>
In-Reply-To: <588856@nixpkgs.nixlore.dev>
References: <588856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588856/commits/65b116a73a5652d60ef40a889d0f724ba98730b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iocsearcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iocsearcher/default.nix b/pkgs/development/python-modules/iocsearcher/default.nix
index b648bb9ac15b..a92eac520e10 100644
--- a/pkgs/development/python-modules/iocsearcher/default.nix
+++ b/pkgs/development/python-modules/iocsearcher/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iocsearcher";
-  version = "3.1.1";
+  version = "3.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "malicialab";
     repo = "iocsearcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2aBghCkAeuNlgZ96wgUWyBNIa/AM0fUq4hvRYPeMJbw=";
+    hash = "sha256-35gyqj37RPVXx0WX79caRt5WjUl5ulNJz9lNyuLgszY=";
   };
 
   build-system = [ setuptools ];
