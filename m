From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vprof: switch to setuptools_80
Date: Sat, 07 Nov 2026 17:15:45 +0000
Message-ID: <584583.patch.344c739c416e@nixpkgs.nixlore.dev>
In-Reply-To: <584583@nixpkgs.nixlore.dev>
References: <584583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584583/commits/344c739c416e150799187811c20b4a217757eadd
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vprof/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vprof/default.nix b/pkgs/development/python-modules/vprof/default.nix
index d2e502dde7de..8e7dcf1e6e33 100644
--- a/pkgs/development/python-modules/vprof/default.nix
+++ b/pkgs/development/python-modules/vprof/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
+  setuptools_80,
   wheel,
   psutil,
 }:
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    setuptools
+    setuptools_80
     wheel
   ];
 
