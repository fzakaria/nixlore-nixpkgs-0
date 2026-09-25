From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] ocamlPackages.piqi-ocaml: fix homepage
Date: Fri, 25 Sep 2026 22:06:12 +0000
Message-ID: <566982.patch.3c81ed8ddc29@nixpkgs.nixlore.dev>
In-Reply-To: <566982@nixpkgs.nixlore.dev>
References: <566982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566982/commits/3c81ed8ddc29933a3696796d6d074bfde787d70a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/piqi-ocaml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/piqi-ocaml/default.nix b/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
index cdcde0f4f924..c67cdaf47d47 100644
--- a/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
+++ b/pkgs/development/ocaml-modules/piqi-ocaml/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Universal schema language and a collection of tools built around it. These are the ocaml bindings";
-    homepage = "https://piqi.org";
+    homepage = "https://github.com/alavrik/piqi";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.maurer ];
     mainProgram = "piqic-ocaml";
