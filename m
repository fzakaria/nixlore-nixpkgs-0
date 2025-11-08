From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop aristid
Date: Sat, 08 Nov 2025 16:40:37 +0000
Message-ID: <459803.patch.2ef8ce729721@nixpkgs.nixlore.dev>
In-Reply-To: <459803@nixpkgs.nixlore.dev>
References: <459803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459803/commits/2ef8ce729721dd3fb318a62e6837ef333e4177de
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2022.
---
 maintainers/maintainer-list.nix              | 6 ------
 nixos/tests/containers-bridge.nix            | 1 -
 nixos/tests/containers-imperative.nix        | 1 -
 nixos/tests/containers-ip.nix                | 1 -
 nixos/tests/containers-portforward.nix       | 1 -
 pkgs/by-name/id/ideviceinstaller/package.nix | 2 +-
 pkgs/by-name/is/ispc/package.nix             | 1 -
 pkgs/by-name/jp/jpegoptim/package.nix        | 2 +-
 pkgs/by-name/mo/mozjpeg/package.nix          | 2 +-
 pkgs/by-name/rq/rq/package.nix               | 5 +----
 10 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7d123951fa41..0bc95ef50325 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2088,12 +2088,6 @@
     githubId = 8049011;
     name = "Arik Grahl";
   };
-  aristid = {
-    email = "aristidb@gmail.com";
-    github = "aristidb";
-    githubId = 30712;
-    name = "Aristid Breitkreuz";
-  };
   ariutta = {
     email = "anders.riutta@gmail.com";
     github = "ariutta";
diff --git a/nixos/tests/containers-bridge.nix b/nixos/tests/containers-bridge.nix
index d95c85616ae8..cfcabab14b5c 100644
--- a/nixos/tests/containers-bridge.nix
+++ b/nixos/tests/containers-bridge.nix
@@ -10,7 +10,6 @@ in
   name = "containers-bridge";
   meta = {
     maintainers = with lib.maintainers; [
-      aristid
       aszlig
     ];
   };
diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index f540368a8c31..eb36ce9df60d 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -3,7 +3,6 @@
   name = "containers-imperative";
   meta = {
     maintainers = with lib.maintainers; [
-      aristid
       aszlig
     ];
   };
diff --git a/nixos/tests/containers-ip.nix b/nixos/tests/containers-ip.nix
index 5ae8e9a2cb15..8dceda8db4c6 100644
--- a/nixos/tests/containers-ip.nix
+++ b/nixos/tests/containers-ip.nix
@@ -17,7 +17,6 @@ in
   name = "containers-ipv4-ipv6";
   meta = {
     maintainers = with lib.maintainers; [
-      aristid
       aszlig
     ];
   };
diff --git a/nixos/tests/containers-portforward.nix b/nixos/tests/containers-portforward.nix
index 2d001cd66cd3..90b0620d757a 100644
--- a/nixos/tests/containers-portforward.nix
+++ b/nixos/tests/containers-portforward.nix
@@ -10,7 +10,6 @@ in
   name = "containers-portforward";
   meta = {
     maintainers = with lib.maintainers; [
-      aristid
       aszlig
       ianwookim
     ];
diff --git a/pkgs/by-name/id/ideviceinstaller/package.nix b/pkgs/by-name/id/ideviceinstaller/package.nix
index 4f4f858e9cdb..839d803c3a41 100644
--- a/pkgs/by-name/id/ideviceinstaller/package.nix
+++ b/pkgs/by-name/id/ideviceinstaller/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ aristid ];
+    maintainers = [ ];
     mainProgram = "ideviceinstaller";
   };
 }
diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
index 6044e7b3ac41..d9de7eed40a6 100644
--- a/pkgs/by-name/is/ispc/package.nix
+++ b/pkgs/by-name/is/ispc/package.nix
@@ -109,7 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ispc/ispc/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      aristid
       thoughtpolice
       athas
       alexfmpe
diff --git a/pkgs/by-name/jp/jpegoptim/package.nix b/pkgs/by-name/jp/jpegoptim/package.nix
index cc64cc65e6ec..fca75e9e1be7 100644
--- a/pkgs/by-name/jp/jpegoptim/package.nix
+++ b/pkgs/by-name/jp/jpegoptim/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "Optimize JPEG files";
     homepage = "https://www.kokkonen.net/tjko/projects.html";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.aristid ];
+    maintainers = [ ];
     platforms = platforms.all;
     mainProgram = "jpegoptim";
   };
diff --git a/pkgs/by-name/mo/mozjpeg/package.nix b/pkgs/by-name/mo/mozjpeg/package.nix
index 4280e414cc71..01c9864f18c7 100644
--- a/pkgs/by-name/mo/mozjpeg/package.nix
+++ b/pkgs/by-name/mo/mozjpeg/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/mozilla/mozjpeg";
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.aristid ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/rq/rq/package.nix b/pkgs/by-name/rq/rq/package.nix
index 7009a75d4d89..47fa08a9fdb8 100644
--- a/pkgs/by-name/rq/rq/package.nix
+++ b/pkgs/by-name/rq/rq/package.nix
@@ -47,9 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "rq";
     homepage = "https://github.com/dflemstr/rq";
     license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [
-      aristid
-      Br1ght0ne
-    ];
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
   };
 })
