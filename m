From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.casatasks: 6.7.5.18 -> 6.7.6.14
Date: Thu, 13 Aug 2026 14:05:42 +0000
Message-ID: <552310.patch.377e8c9a26b7@nixpkgs.nixlore.dev>
In-Reply-To: <552310@nixpkgs.nixlore.dev>
References: <552310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552310/commits/377e8c9a26b7c3d1ea079426133d8cc38457b446
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/casatasks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/casatasks/default.nix b/pkgs/development/python-modules/casatasks/default.nix
index f778b3340490..0f51aa51a6b8 100644
--- a/pkgs/development/python-modules/casatasks/default.nix
+++ b/pkgs/development/python-modules/casatasks/default.nix
@@ -21,12 +21,12 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "casatasks";
-  version = "6.7.5.18";
+  version = "6.7.6.14";
 
   src = fetchgit {
     url = "https://open-bitbucket.nrao.edu/scm/casa/casa6.git";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-75oIlaNAyu70KWSjz38LoYAvV7RJgzH/X9uBnGpriF4=";
+    hash = "sha256-ZMcowd7EqP5CO6JNbvbOZ3X9boPKKMUwRL2RBCHTo34=";
     fetchSubmodules = false;
   };
 
