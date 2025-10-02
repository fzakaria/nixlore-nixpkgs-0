From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.domainslib:_0.5.1_=E2=86=92_0.5.2?=
Date: Thu, 02 Oct 2025 20:27:20 +0000
Message-ID: <448071.patch.59d229b5e002@nixpkgs.nixlore.dev>
In-Reply-To: <448071@nixpkgs.nixlore.dev>
References: <448071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448071/commits/59d229b5e002eeeed064ecf91b9ed8402e0736f6
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/domainslib/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/domainslib/default.nix b/pkgs/development/ocaml-modules/domainslib/default.nix
index aa3cd5e5be1d..ca5c00d68acb 100644
--- a/pkgs/development/ocaml-modules/domainslib/default.nix
+++ b/pkgs/development/ocaml-modules/domainslib/default.nix
@@ -11,13 +11,13 @@
 
 buildDunePackage rec {
   pname = "domainslib";
-  version = "0.5.1";
+  version = "0.5.2";
 
   minimalOCamlVersion = "5.0";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/domainslib/releases/download/${version}/domainslib-${version}.tbz";
-    hash = "sha256-KMJd+6XZmUSXNsXW/KXgvnFtgY9vODeW3vhL77mDXQE=";
+    hash = "sha256-pyDs4stBsqWRrRpEotuezVVz6Le1ES6NRtDydfmvHK8=";
   };
 
   propagatedBuildInputs = [
@@ -37,6 +37,5 @@ buildDunePackage rec {
     description = "Nested-parallel programming";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.vbgl ];
-    broken = true; # Not compatible with saturn > 0.4.0
   };
 }
