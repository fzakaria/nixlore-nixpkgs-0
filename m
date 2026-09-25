From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] ocamlPackages.xml-light: fix homepage
Date: Fri, 25 Sep 2026 22:06:09 +0000
Message-ID: <566982.patch.95cb4741ca82@nixpkgs.nixlore.dev>
In-Reply-To: <566982@nixpkgs.nixlore.dev>
References: <566982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566982/commits/95cb4741ca82007f2ffdade6450502ab0c86789c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/xml-light/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/xml-light/default.nix b/pkgs/development/ocaml-modules/xml-light/default.nix
index 8d0bf0dd9be2..755aea2c1ab8 100644
--- a/pkgs/development/ocaml-modules/xml-light/default.nix
+++ b/pkgs/development/ocaml-modules/xml-light/default.nix
@@ -25,7 +25,7 @@ buildDunePackage rec {
       entirely written in OCaml, hence it does not require additional C
       library.
     '';
-    homepage = "http://tech.motion-twin.com/xmllight.html";
+    homepage = "https://github.com/ncannasse/xml-light";
     license = lib.licenses.lgpl21;
     maintainers = [ lib.maintainers.romildo ];
   };
