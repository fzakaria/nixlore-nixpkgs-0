From: "billow" <billow.fun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.domainslib: 0.5.1 -> 0.5.2
Date: Fri, 03 Oct 2025 23:18:49 +0000
Message-ID: <448376.patch.80e0ae432db4@nixpkgs.nixlore.dev>
In-Reply-To: <448376@nixpkgs.nixlore.dev>
References: <448376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448376/commits/80e0ae432db48e201a4e2cfa2d295c92ca4dae58
X-GitHub-Login: b1llow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/domainslib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/domainslib/default.nix b/pkgs/development/ocaml-modules/domainslib/default.nix
index aa3cd5e5be1d..52ff5e52e057 100644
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
+    hash = "sha256-pyDs4stBsqWRrRpEotuezVVz6Le1ES6NRtDydfmvHK9=";
   };
 
   propagatedBuildInputs = [
@@ -37,6 +37,6 @@ buildDunePackage rec {
     description = "Nested-parallel programming";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.vbgl ];
-    broken = true; # Not compatible with saturn > 0.4.0
+    broken = false;
   };
 }
