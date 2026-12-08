From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.caqti: modernize and fix license
Date: Tue, 08 Dec 2026 15:31:39 +0000
Message-ID: <599383.patch.53edb4352144@nixpkgs.nixlore.dev>
In-Reply-To: <599383@nixpkgs.nixlore.dev>
References: <599383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599383/commits/53edb4352144c55ace25ad304a635b7b61db76e7
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is licensed under LGPL-3.0 WITH LGPL-3.0-linking-exception.
---
 pkgs/development/ocaml-modules/caqti/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 23e6e0461351..75e1a9e4581e 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -47,10 +47,7 @@ buildDunePackage (finalAttrs: {
 
   meta = {
     description = "Unified interface to relational database libraries";
-    license = with lib.licenses; [
-      lgpl3Plus
-      ocamlLgplLinkingException
-    ];
+    license = with lib.licenses; WITH lgpl3Plus lgpl3LinkingException;
     maintainers = with lib.maintainers; [ bcc32 ];
     homepage = "https://github.com/paurkedal/ocaml-caqti";
   };
