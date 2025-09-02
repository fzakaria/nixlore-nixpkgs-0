From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.domainslib: 0.5.1 -> 0.5.2
Date: Tue, 02 Sep 2025 07:36:24 +0000
Message-ID: <439445.patch.630fe61eb31b@nixpkgs.nixlore.dev>
In-Reply-To: <439445@nixpkgs.nixlore.dev>
References: <439445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439445/commits/630fe61eb31bb9847f61e260cd7927bced4a77ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/domainslib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/domainslib/default.nix b/pkgs/development/ocaml-modules/domainslib/default.nix
index aa3cd5e5be1d..8ca1dfa687a2 100644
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
