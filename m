From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casacpp: 6.7.5.18 -> 6.7.6.14
Date: Tue, 25 Aug 2026 17:36:18 +0000
Message-ID: <556466.patch.8f384f960728@nixpkgs.nixlore.dev>
In-Reply-To: <556466@nixpkgs.nixlore.dev>
References: <556466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556466/commits/8f384f96072893e65a8331c684fae4ee053f356c
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casacpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/casacpp/package.nix b/pkgs/by-name/ca/casacpp/package.nix
index 26495a1573e6..86216bc2b310 100644
--- a/pkgs/by-name/ca/casacpp/package.nix
+++ b/pkgs/by-name/ca/casacpp/package.nix
@@ -44,12 +44,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "casacpp";
-  version = "6.7.5.18";
+  version = "6.7.6.14";
 
   src = fetchgit {
     url = "https://open-bitbucket.nrao.edu/scm/casa/casa6.git";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-75oIlaNAyu70KWSjz38LoYAvV7RJgzH/X9uBnGpriF4=";
+    hash = "sha256-ZMcowd7EqP5CO6JNbvbOZ3X9boPKKMUwRL2RBCHTo34=";
     fetchSubmodules = false;
   };
 
