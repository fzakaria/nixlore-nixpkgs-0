From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.casatools: 6.7.5.18 -> 6.7.6.14
Date: Thu, 13 Aug 2026 14:05:41 +0000
Message-ID: <552310.patch.36237f4482ef@nixpkgs.nixlore.dev>
In-Reply-To: <552310@nixpkgs.nixlore.dev>
References: <552310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552310/commits/36237f4482ef457be3bb9cf88066795f55969011
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/casatools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/casatools/default.nix b/pkgs/development/python-modules/casatools/default.nix
index 868891e5dc4a..342c7a1233cf 100644
--- a/pkgs/development/python-modules/casatools/default.nix
+++ b/pkgs/development/python-modules/casatools/default.nix
@@ -27,12 +27,12 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "casatools";
-  version = "6.7.5.18";
+  version = "6.7.6.14";
 
   src = fetchgit {
     url = "https://open-bitbucket.nrao.edu/scm/casa/casa6.git";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-75oIlaNAyu70KWSjz38LoYAvV7RJgzH/X9uBnGpriF4=";
+    hash = "sha256-ZMcowd7EqP5CO6JNbvbOZ3X9boPKKMUwRL2RBCHTo34=";
     fetchSubmodules = false;
   };
 
