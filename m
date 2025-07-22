From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ocamlPackages.melange-json(-native): add vog to maintainers
Date: Tue, 22 Jul 2025 15:46:52 +0000
Message-ID: <427482.patch.9b1c8d610612@nixpkgs.nixlore.dev>
In-Reply-To: <427482@nixpkgs.nixlore.dev>
References: <427482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427482/commits/9b1c8d610612e8a73c3203a282324d124bca43ed
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/melange-json/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
index 69b2e7004ab5..140eb0029576 100644
--- a/pkgs/development/ocaml-modules/melange-json/default.nix
+++ b/pkgs/development/ocaml-modules/melange-json/default.nix
@@ -27,6 +27,9 @@ buildDunePackage rec {
     description = "Compositional JSON encode/decode library and PPX for Melange and OCaml";
     homepage = "https://github.com/melange-community/melange-json";
     license = lib.licenses.lgpl3;
-    maintainers = [ lib.maintainers.GirardR1006 ];
+    maintainers = [
+      lib.maintainers.GirardR1006
+      lib.maintainers.vog
+    ];
   };
 }
