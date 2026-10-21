From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ca-certs-nss: 3.129-1 -> 3.131.1
Date: Wed, 21 Oct 2026 11:45:42 +0000
Message-ID: <576801.patch.229474af0a04@nixpkgs.nixlore.dev>
In-Reply-To: <576801@nixpkgs.nixlore.dev>
References: <576801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576801/commits/229474af0a04988fba3668841fb055dfff362709
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ca-certs-nss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
index 7341b7bc9974..16ad34e2abe7 100644
--- a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
@@ -14,13 +14,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ca-certs-nss";
-  version = "3.129-1";
+  version = "3.131.1";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/mirage/ca-certs-nss/releases/download/v${finalAttrs.version}/ca-certs-nss-${finalAttrs.version}.tbz";
-    hash = "sha256-ann6i152EHfGzYgft4syqB8lKk7fnHwAJwe6a7XnRFk=";
+    hash = "sha256-hqUGz/mNxj6+xLDuQPYDR/KCnzevVq4k9Jsby4PDoCA=";
   };
 
   propagatedBuildInputs = [
