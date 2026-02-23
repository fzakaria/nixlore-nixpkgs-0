From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.scipy: 1.17.0 -> 1.17.1
Date: Mon, 23 Feb 2026 11:27:39 +0000
Message-ID: <493287.patch.6a4779161b8e@nixpkgs.nixlore.dev>
In-Reply-To: <493287@nixpkgs.nixlore.dev>
References: <493287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493287/commits/6a4779161b8e9f9485c431dc59fefcfb4b42cb05
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipy/scipy/compare/v1.17.0...v1.17.1

Changelog: https://github.com/scipy/scipy/releases/tag/v1.17.1
---
 pkgs/development/python-modules/scipy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 3bbd316e8178..8f1a6e2bfc8e 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -45,14 +45,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scipy";
-  version = "1.17.0";
+  version = "1.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipy";
     repo = "scipy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bDcM/RGfce/ZTYpTBNpKmX/7rXDqQs7rYkAmeXtzkZk=";
+    hash = "sha256-lFmqdbCf7pcosdZ7RFMv+8H9+ztMJbDS5g5fQs8Nws8=";
     fetchSubmodules = true;
   };
 
