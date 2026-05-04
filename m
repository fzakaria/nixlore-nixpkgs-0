From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mlbdd: set license
Date: Mon, 04 May 2026 14:12:26 +0000
Message-ID: <516520.patch.72e0d2accd36@nixpkgs.nixlore.dev>
In-Reply-To: <516520@nixpkgs.nixlore.dev>
References: <516520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516520/commits/72e0d2accd36bce0d68ab6427e813a3539ca390b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/arlencox/mlbdd/blob/master/LICENSE.txt
---
 pkgs/development/ocaml-modules/mlbdd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/mlbdd/default.nix b/pkgs/development/ocaml-modules/mlbdd/default.nix
index 5adf079d24b6..dd72cb9e8f89 100644
--- a/pkgs/development/ocaml-modules/mlbdd/default.nix
+++ b/pkgs/development/ocaml-modules/mlbdd/default.nix
@@ -26,5 +26,6 @@ buildDunePackage {
     homepage = "https://github.com/arlencox/mlbdd";
     description = "Not-quite-so-simple Binary Decision Diagrams implementation for OCaml";
     maintainers = with lib.maintainers; [ katrinafyi ];
+    license = lib.licenses.mit;
   };
 }
