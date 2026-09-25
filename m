From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] ocamlPackages.sawja: fix homepage
Date: Fri, 25 Sep 2026 22:06:11 +0000
Message-ID: <566982.patch.12ea6e942375@nixpkgs.nixlore.dev>
In-Reply-To: <566982@nixpkgs.nixlore.dev>
References: <566982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566982/commits/12ea6e9423750445cb685deaadceabc45490b507
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/sawja/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/sawja/default.nix b/pkgs/development/ocaml-modules/sawja/default.nix
index 197e1627d1ff..0d7409e747ea 100644
--- a/pkgs/development/ocaml-modules/sawja/default.nix
+++ b/pkgs/development/ocaml-modules/sawja/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Library written in OCaml, relying on Javalib to provide a high level representation of Java bytecode programs";
-    homepage = "http://sawja.inria.fr/";
+    homepage = "https://github.com/javalib-team/sawja";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.vbgl ];
     inherit (ocaml.meta) platforms;
