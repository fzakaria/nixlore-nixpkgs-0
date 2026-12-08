From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.caqti: modernize and fix license
Date: Tue, 08 Dec 2026 16:13:44 +0000
Message-ID: <599467.patch.0e9c7c047fb1@nixpkgs.nixlore.dev>
In-Reply-To: <599467@nixpkgs.nixlore.dev>
References: <599467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599467/commits/0e9c7c047fb101f1a079d4b33fe250529f183334
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is licensed under LGPL-3.0 WITH LGPL-3.0-linking-exception.

(cherry picked from commit 53edb4352144c55ace25ad304a635b7b61db76e7)
---
 pkgs/development/ocaml-modules/caqti/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 33fce6590df3..0f149809b9e0 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -49,10 +49,7 @@ buildDunePackage (finalAttrs: {
 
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
