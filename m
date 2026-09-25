From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] ocaml_make: fix homepage
Date: Fri, 25 Sep 2026 22:34:06 +0000
Message-ID: <566990.patch.b1d78e6fea1f@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/b1d78e6fea1fa45d7b844488ce830bd95f3da455
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocaml_make/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oc/ocaml_make/package.nix b/pkgs/by-name/oc/ocaml_make/package.nix
index 0f1431e07418..2e3e91da1c8f 100644
--- a/pkgs/by-name/oc/ocaml_make/package.nix
+++ b/pkgs/by-name/oc/ocaml_make/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   setupHook = ./setup-hook.sh;
 
   meta = {
-    homepage = "http://www.ocaml.info/home/ocaml_sources.html";
+    homepage = "https://mmottl.github.io/ocaml-makefile/";
     description = "Generic OCaml Makefile for GNU Make";
     license = with lib.licenses; [
       lgpl21Only
