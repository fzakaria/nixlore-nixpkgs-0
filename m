From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ocamlPackages.ocurl: fix homepage
Date: Fri, 25 Sep 2026 22:06:15 +0000
Message-ID: <566982.patch.371397ae4cbc@nixpkgs.nixlore.dev>
In-Reply-To: <566982@nixpkgs.nixlore.dev>
References: <566982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566982/commits/371397ae4cbc776b04422e4146b316c960319d7e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocurl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ocurl/default.nix b/pkgs/development/ocaml-modules/ocurl/default.nix
index aed74a0360bf..6b760091428d 100644
--- a/pkgs/development/ocaml-modules/ocurl/default.nix
+++ b/pkgs/development/ocaml-modules/ocurl/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "OCaml bindings to libcurl (deprecated)";
     license = lib.licenses.mit;
-    homepage = "http://ygrek.org.ua/p/ocurl/";
+    homepage = "https://ygrek.org/p/ocurl/";
     maintainers = with lib.maintainers; [
       dandellion
       bennofs
