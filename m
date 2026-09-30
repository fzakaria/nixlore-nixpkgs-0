From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ocamlPackages.monocypher: disable for OCaml < 4.13
Date: Wed, 30 Sep 2026 07:51:33 +0000
Message-ID: <568522.patch.592e0fa2d94a@nixpkgs.nixlore.dev>
In-Reply-To: <568522@nixpkgs.nixlore.dev>
References: <568522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568522/commits/592e0fa2d94a6a460a10cfb1816849522bddb53f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/monocypher/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/monocypher/default.nix b/pkgs/development/ocaml-modules/monocypher/default.nix
index 0a7c1a4d240b..3c5a8c202320 100644
--- a/pkgs/development/ocaml-modules/monocypher/default.nix
+++ b/pkgs/development/ocaml-modules/monocypher/default.nix
@@ -10,6 +10,8 @@ buildDunePackage (finalAttrs: {
   pname = "monocypher";
   version = "0.3.0";
 
+  minimalOCamlVersion = "4.13";
+
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
