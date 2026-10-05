From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-test: 0.19.2-1 -> 0.19.3-0
Date: Mon, 05 Oct 2026 23:13:55 +0000
Message-ID: <570660.patch.f8d47d842ffa@nixpkgs.nixlore.dev>
In-Reply-To: <570660@nixpkgs.nixlore.dev>
References: <570660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570660/commits/f8d47d842ffa2e2cd2873fce05ddeb1af1fd6f07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/elm/packages/elm-test/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-test/default.nix b/pkgs/development/compilers/elm/packages/elm-test/default.nix
index af513797d5b1..4387f466f01a 100644
--- a/pkgs/development/compilers/elm/packages/elm-test/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-test/default.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "elm-test";
-  version = "0.19.2-1";
+  version = "0.19.3-0";
 
   src = fetchFromGitHub {
     owner = "rtfeldman";
     repo = "node-test-runner";
     rev = version;
-    hash = "sha256-xgz+YkVpHHsTx0BYs3BmSI/X+glnRmFSoT+TURn+F/4=";
+    hash = "sha256-l/IXzsDL4O2ldwdTZ4G5+kgBdkBmKbjOkZZYChdLOVA=";
   };
 
-  npmDepsHash = "sha256-BHAJz/7k5ZZ0n2gi69DLau2JvFNhS2iKIRXe32mT+Z8=";
+  npmDepsHash = "sha256-V5ZI27VF1FkY9oP0F3udyg7zXNfS7V1gR6KyWTMnCag=";
 
   postPatch = ''
     sed -i '/elm-tooling install/d' package.json
