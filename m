From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfritzhome: 0.6.20 -> 0.6.21
Date: Wed, 23 Sep 2026 23:02:33 +0000
Message-ID: <566347.patch.022418d9c3ed@nixpkgs.nixlore.dev>
In-Reply-To: <566347@nixpkgs.nixlore.dev>
References: <566347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566347/commits/022418d9c3ed4a44ee9dd9f89dacbcc9fde22255
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hthiery/python-fritzhome/compare/0.6.20...0.6.21

Changelog: https://github.com/hthiery/python-fritzhome/releases/tag/0.6.21
---
 pkgs/development/python-modules/pyfritzhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfritzhome/default.nix b/pkgs/development/python-modules/pyfritzhome/default.nix
index b970fe4ffc7e..02d0c84449d0 100644
--- a/pkgs/development/python-modules/pyfritzhome/default.nix
+++ b/pkgs/development/python-modules/pyfritzhome/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfritzhome";
-  version = "0.6.20";
+  version = "0.6.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hthiery";
     repo = "python-fritzhome";
     tag = finalAttrs.version;
-    hash = "sha256-d79SS4zHsMD5aGuMNFnxwDV1IgU+0bwva/jUcfds9Hw=";
+    hash = "sha256-ZUJUugUkg2vOv4g8sUFkBPR4Whr9ucGhnFUBdJftaMk=";
   };
 
   build-system = [ setuptools ];
