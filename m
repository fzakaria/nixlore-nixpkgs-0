From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocaml-ng.ocamlPackages_4_13.ocaml-lsp: mark as broken
Date: Wed, 07 Jan 2026 06:00:41 +0000
Message-ID: <477642.patch.1a440e3d533f@nixpkgs.nixlore.dev>
In-Reply-To: <477642@nixpkgs.nixlore.dev>
References: <477642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477642/commits/1a440e3d533ff767b13e62d504630f1eca4fceec
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocaml-lsp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/ocaml-lsp/default.nix b/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
index fe4d5e5fa1aa..83ca1daffd9e 100644
--- a/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-lsp/default.nix
@@ -85,5 +85,6 @@ buildDunePackage rec {
   meta = lsp.meta // {
     description = "OCaml Language Server Protocol implementation";
     mainProgram = "ocamllsp";
+    broken = lib.versions.majorMinor ocaml.version == "4.13";
   };
 }
