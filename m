From: =?utf-8?q?Andreas_St=C3=BChrk?= <andy@hammerhartes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove myself as maintainer from most packages
Date: Fri, 24 Oct 2025 16:39:20 +0000
Message-ID: <455293.patch.ddee9d53fdc3@nixpkgs.nixlore.dev>
In-Reply-To: <455293@nixpkgs.nixlore.dev>
References: <455293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455293/commits/ddee9d53fdc36038851b4ad8e5f3e3c2ff7ec273
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mostly has been reality for a while now. I still use some of the
packages, but don't have the capacity to maintain them.
---
 maintainers/team-list.nix                                        | 1 -
 nixos/tests/aesmd.nix                                            | 1 -
 pkgs/by-name/pu/pulumi/package.nix                               | 1 -
 pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix     | 1 -
 pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix   | 1 -
 pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix        | 1 -
 pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix         | 1 -
 .../pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix       | 1 -
 pkgs/by-name/sg/sgx-azure-dcap-client/package.nix                | 1 -
 pkgs/by-name/sg/sgx-ssl/package.nix                              | 1 -
 10 files changed, 10 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 89fcb5dc007e..39e07c3294cc 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1260,7 +1260,6 @@ with lib.maintainers;
       samasaur
       stephank
       trepetti
-      trundle
     ];
     scope = "Maintain Swift compiler suite for NixOS.";
     shortName = "Swift";
diff --git a/nixos/tests/aesmd.nix b/nixos/tests/aesmd.nix
index b7939508b0e3..f541cba289bf 100644
--- a/nixos/tests/aesmd.nix
+++ b/nixos/tests/aesmd.nix
@@ -3,7 +3,6 @@
   name = "aesmd";
   meta = {
     maintainers = with lib.maintainers; [
-      trundle
       veehaitch
     ];
   };
diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index e981ff31fedc..ee00476e5003 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -187,7 +187,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     mainProgram = "pulumi";
     maintainers = with lib.maintainers; [
-      trundle
       veehaitch
       tie
     ];
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
index af57f166b702..38f8b999164f 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix
@@ -33,7 +33,6 @@ mkPulumiPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       veehaitch
-      trundle
     ];
   };
 }
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
index 75356bff0221..9d8798999e50 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-azure-native/package.nix
@@ -38,7 +38,6 @@ mkPulumiPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       veehaitch
-      trundle
     ];
   };
 }
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
index 30910187208b..8e6c919b3e46 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-command/package.nix
@@ -32,7 +32,6 @@ mkPulumiPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       veehaitch
-      trundle
     ];
   };
 }
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
index 63461ae13713..1180c64ee6b7 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-random/package.nix
@@ -22,7 +22,6 @@ mkPulumiPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       veehaitch
-      trundle
     ];
   };
 }
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix
index f74d82ec1268..11729d2e29f2 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-yandex-unofficial/package.nix
@@ -25,7 +25,6 @@ mkPulumiPackage rec {
     maintainers = with maintainers; [
       tie
       veehaitch
-      trundle
     ];
     mainProgram = cmdRes;
   };
diff --git a/pkgs/by-name/sg/sgx-azure-dcap-client/package.nix b/pkgs/by-name/sg/sgx-azure-dcap-client/package.nix
index bbb193b325eb..136bb5bc3474 100644
--- a/pkgs/by-name/sg/sgx-azure-dcap-client/package.nix
+++ b/pkgs/by-name/sg/sgx-azure-dcap-client/package.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/microsoft/azure-dcap-client";
     maintainers = with lib.maintainers; [
       phlip9
-      trundle
       veehaitch
     ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/sg/sgx-ssl/package.nix b/pkgs/by-name/sg/sgx-ssl/package.nix
index 18bf86f99435..cac1c5e28a75 100644
--- a/pkgs/by-name/sg/sgx-ssl/package.nix
+++ b/pkgs/by-name/sg/sgx-ssl/package.nix
@@ -84,7 +84,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/intel/intel-sgx-ssl";
     maintainers = with lib.maintainers; [
       phlip9
-      trundle
       veehaitch
     ];
     platforms = [ "x86_64-linux" ];
