From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hoomd-blue: 7.2.1 -> 7.2.2
Date: Fri, 20 Nov 2026 07:03:59 +0000
Message-ID: <590754.patch.82d40a85d844@nixpkgs.nixlore.dev>
In-Reply-To: <590754@nixpkgs.nixlore.dev>
References: <590754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590754/commits/82d40a85d84480a66d1cfcc7861006632258dada
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hoomd-blue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
index cd155803c41a..6b166e2198b0 100644
--- a/pkgs/development/python-modules/hoomd-blue/default.nix
+++ b/pkgs/development/python-modules/hoomd-blue/default.nix
@@ -26,7 +26,7 @@
   withMpi ? false,
 }:
 buildPythonPackage (finalAttrs: {
-  version = "7.2.1";
+  version = "7.2.2";
   pname = "hoomd-blue";
   pyproject = false; # build with cmake
 
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
     owner = "glotzerlab";
     repo = "hoomd-blue";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nRANjVcKyttXzofEJWpriCaI1MN2XIns5bVcrQ2jOC0=";
+    hash = "sha256-t4/tcTtBq8rxF2/QkAtrKEJ9fW/exKnEtQ7Oddx+IqY=";
     fetchSubmodules = true;
   };
 
