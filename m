From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obuild: fix license
Date: Wed, 07 Oct 2026 16:01:42 +0000
Message-ID: <571382.patch.fee9f3d2eab0@nixpkgs.nixlore.dev>
In-Reply-To: <571382@nixpkgs.nixlore.dev>
References: <571382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571382/commits/fee9f3d2eab0b9a1011da3e33fa2f62e4eb85582
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ob/obuild/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obuild/package.nix b/pkgs/by-name/ob/obuild/package.nix
index b871bc14eba7..cb09daad0f40 100644
--- a/pkgs/by-name/ob/obuild/package.nix
+++ b/pkgs/by-name/ob/obuild/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/ocaml-obuild/obuild";
     inherit (ocamlPackages.ocaml.meta) platforms;
     description = "Simple package build system for OCaml";
-    license = lib.licenses.lgpl21;
+    license = lib.licenses.bsd2;
     maintainers = [ ];
   };
 })
