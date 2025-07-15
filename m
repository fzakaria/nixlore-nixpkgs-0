From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.class=5Fgroup=5Fvdf:_0.0.4_=E2=86=92_?= =?utf-8?q?0.0.5?=
Date: Tue, 15 Jul 2025 04:53:50 +0000
Message-ID: <425293.patch.0dd0e31930d2@nixpkgs.nixlore.dev>
In-Reply-To: <425293@nixpkgs.nixlore.dev>
References: <425293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425293/commits/0dd0e31930d2ea4e069ccba72570b0823c95b070
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/class_group_vdf/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/class_group_vdf/default.nix b/pkgs/development/ocaml-modules/class_group_vdf/default.nix
index e36c34634919..cb0330b7cd75 100644
--- a/pkgs/development/ocaml-modules/class_group_vdf/default.nix
+++ b/pkgs/development/ocaml-modules/class_group_vdf/default.nix
@@ -8,6 +8,7 @@
   dune-configurator,
   zarith,
   integers,
+  stdlib-random,
   alcotest,
   bisect_ppx,
 }:
@@ -15,14 +16,13 @@
 buildDunePackage (
   rec {
     pname = "class_group_vdf";
-    version = "0.0.4";
-    duneVersion = "3";
+    version = "0.0.5";
 
     src = fetchFromGitLab {
       owner = "nomadic-labs/cryptography";
       repo = "ocaml-chia-vdf";
       rev = "v${version}";
-      hash = "sha256-KvpnX2DTUyfKARNWHC2lLBGH2Ou2GfRKjw05lu4jbBs=";
+      hash = "sha256-/wPlS9JrQH+4kvEzsn2DCkAFhu0LMxlIIKQZ9jOJkco=";
     };
 
     minimalOCamlVersion = "4.08";
@@ -40,6 +40,7 @@ buildDunePackage (
     propagatedBuildInputs = [
       zarith
       integers
+      stdlib-random
     ];
 
     checkInputs = [
