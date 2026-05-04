From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.camlp4: set license
Date: Mon, 04 May 2026 14:13:23 +0000
Message-ID: <516522.patch.257f99c06900@nixpkgs.nixlore.dev>
In-Reply-To: <516522@nixpkgs.nixlore.dev>
References: <516522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516522/commits/257f99c0690031d9ee789c0bb09f2a7fc3c1d507
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/camlp4/camlp4/blob/trunk/LICENSE
---
 pkgs/development/tools/ocaml/camlp4/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/ocaml/camlp4/default.nix b/pkgs/development/tools/ocaml/camlp4/default.nix
index 4f0a11ab5467..9b28e342de4c 100644
--- a/pkgs/development/tools/ocaml/camlp4/default.nix
+++ b/pkgs/development/tools/ocaml/camlp4/default.nix
@@ -153,5 +153,6 @@ else
       description = "Software system for writing extensible parsers for programming languages";
       homepage = "https://github.com/ocaml/camlp4";
       platforms = ocaml.meta.platforms or [ ];
+      license = lib.licenses.WITH lib.licenses.lgpl2Only lib.licenses.ocamlLgplLinkingException;
     };
   }
