From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlmod: set license
Date: Mon, 04 May 2026 14:14:47 +0000
Message-ID: <516526.patch.e11ffa6c6060@nixpkgs.nixlore.dev>
In-Reply-To: <516526@nixpkgs.nixlore.dev>
References: <516526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516526/commits/e11ffa6c6060d417a6adb44906ba05f779ee6952
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/gildor478/ocamlmod/blob/master/COPYING.txt
---
 pkgs/development/tools/ocaml/ocamlmod/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/ocaml/ocamlmod/default.nix b/pkgs/development/tools/ocaml/ocamlmod/default.nix
index f4b614db8db5..3ca84aabd0c4 100644
--- a/pkgs/development/tools/ocaml/ocamlmod/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlmod/default.nix
@@ -26,5 +26,6 @@ buildDunePackage (finalAttrs: {
     homepage = "https://github.com/gildor478/ocamlmod";
     description = "Generate OCaml modules from source files";
     mainProgram = "ocamlmod";
+    license = lib.licenses.WITH lib.licenses.lgpl21Only lib.licenses.ocamlLgplLinkingException;
   };
 })
