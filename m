From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lomiri,lomiri-qt6}.lomiri-download-manager: 0.3.2 -> 0.3.3
Date: Sun, 20 Sep 2026 20:06:52 +0000
Message-ID: <565326.patch.f9bfe3dda0dd@nixpkgs.nixlore.dev>
In-Reply-To: <565326@nixpkgs.nixlore.dev>
References: <565326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565326/commits/f9bfe3dda0ddcfa82fbfd4c0b515f065a84e4ed1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/services/lomiri-download-manager/default.nix     | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
index 2742499463ca..7eabcdf5e495 100644
--- a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
@@ -15,6 +15,7 @@
   graphviz,
   gtest,
   libapparmor,
+  libcap,
   lomiri-api,
   pkg-config,
   python3,
@@ -32,13 +33,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lomiri-download-manager";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-download-manager";
     tag = finalAttrs.version;
-    hash = "sha256-FJcc8Y+AFAxiTj7JGLAlDkviEwMBpsDjuibJP6hgVNY=";
+    hash = "sha256-2hQ7HBDFgezFLed7It9vNfKTCrWCaLFxhYeFM4pBuEs=";
   };
 
   outputs = [
@@ -80,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake-extras
     glog
     libapparmor
+    libcap
     lomiri-api
     qtbase
     qtdeclarative
