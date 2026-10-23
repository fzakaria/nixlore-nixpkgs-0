From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mujoco: 3.16.0 -> 3.17.0
Date: Fri, 23 Oct 2026 13:33:36 +0000
Message-ID: <577866.patch.9cce9960f771@nixpkgs.nixlore.dev>
In-Reply-To: <577866@nixpkgs.nixlore.dev>
References: <577866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577866/commits/9cce9960f7713df637ba979dd574e257d404fac1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-deepmind/mujoco/compare/3.16.0...3.17.0

Changelog: https://mujoco.readthedocs.io/en/3.17.0/changelog.html
---
 pkgs/by-name/mu/mujoco/package.nix                      | 8 ++++----
 pkgs/development/python-modules/mujoco-warp/default.nix | 2 +-
 pkgs/development/python-modules/mujoco/default.nix      | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index d09bfc40f004..ff90cdf36bab 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -26,8 +26,8 @@ let
     benchmark = fetchFromGitHub {
       owner = "google";
       repo = "benchmark";
-      rev = "834a61fc65e8b7885fcf177f1230ae4b897118fa";
-      hash = "sha256-V5pVCG5QdFlgBIVKMv4jyTTB22BWfTHD3HolVPDFpgQ=";
+      rev = "a6b4a9f00b36c19af9997d68a1cf6e0b5b3d032c";
+      hash = "sha256-yJzrkJxJUtCXmBJK474mu4MHJTT6ZnNnBRNwuCkRHEo=";
     };
     ccd = fetchFromGitHub {
       owner = "danfis";
@@ -90,7 +90,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mujoco";
-  version = "3.16.0";
+  version = "3.17.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco";
     tag = finalAttrs.version;
-    hash = "sha256-pL4wtmbsRuOWsS1vfThThxvIU8EFtYU9ITaMSrSjA3I=";
+    hash = "sha256-sa8mqUk28IMwjXZSc1xGBWxutnf/q/Yf12TwpqBJyE4=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
index ba5689ce70fe..7875ff2ab96a 100644
--- a/pkgs/development/python-modules/mujoco-warp/default.nix
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "google-deepmind";
     repo = "mujoco_warp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oERRAW6Y5EmI5xoRqLBi11te7idx0rh6YRvcrxsJIlM=";
+    hash = "sha256-uk/h7Rl5jrR8fPsYvJ6zy4+y9vMTpQ0mmCQys9eTUg8=";
   };
 
   build-system = [
diff --git a/pkgs/development/python-modules/mujoco/default.nix b/pkgs/development/python-modules/mujoco/default.nix
index 2fa6471e1a78..6e83226cbd7c 100644
--- a/pkgs/development/python-modules/mujoco/default.nix
+++ b/pkgs/development/python-modules/mujoco/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
   # in the project's CI.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-dqXof4nGjmYWUZkUzYrAbcC2DNkQjvSu+S4+UG9Z3FM=";
+    hash = "sha256-XknBWQXno56qHvscroCagcX1wkOUZ/I+fm44NiTZV74=";
   };
 
   nativeBuildInputs = [ cmake ];
