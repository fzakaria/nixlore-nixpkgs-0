From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ocamlPackages.symex: disable for OCaml < 5.1
Date: Wed, 30 Sep 2026 07:51:34 +0000
Message-ID: <568522.patch.7dedc24add82@nixpkgs.nixlore.dev>
In-Reply-To: <568522@nixpkgs.nixlore.dev>
References: <568522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568522/commits/7dedc24add82fb913643a7b7548bf838f524ae6a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/symex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/symex/default.nix b/pkgs/development/ocaml-modules/symex/default.nix
index b9ab401cefbb..ec116f1058d7 100644
--- a/pkgs/development/ocaml-modules/symex/default.nix
+++ b/pkgs/development/ocaml-modules/symex/default.nix
@@ -11,6 +11,8 @@ buildDunePackage (finalAttrs: {
   pname = "symex";
   version = "0.2";
 
+  minimalOCamlVersion = "5.1";
+
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "symex";
