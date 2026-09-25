From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] ocamlPackages.sosa: fix homepage
Date: Fri, 25 Sep 2026 22:06:16 +0000
Message-ID: <566982.patch.8e67c7d2a39f@nixpkgs.nixlore.dev>
In-Reply-To: <566982@nixpkgs.nixlore.dev>
References: <566982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566982/commits/8e67c7d2a39f4c32f9aabaab981fde04fe830565
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/sosa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/sosa/default.nix b/pkgs/development/ocaml-modules/sosa/default.nix
index 9eb2da21118b..2182e1ba4ce6 100644
--- a/pkgs/development/ocaml-modules/sosa/default.nix
+++ b/pkgs/development/ocaml-modules/sosa/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   meta = {
-    homepage = "http://www.hammerlab.org/docs/sosa/master/index.html";
+    homepage = "https://github.com/hammerlab/sosa";
     description = "Sane OCaml String API";
     license = lib.licenses.isc;
     maintainers = [ ];
