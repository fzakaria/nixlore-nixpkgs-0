From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ubase: fix license
Date: Mon, 12 Oct 2026 15:33:06 +0000
Message-ID: <573250.patch.33e16b07791c@nixpkgs.nixlore.dev>
In-Reply-To: <573250@nixpkgs.nixlore.dev>
References: <573250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573250/commits/33e16b07791c11bb922c9b1bee98a09e2b237dcc
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/ocaml-modules/ubase/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ubase/default.nix b/pkgs/development/ocaml-modules/ubase/default.nix
index daa7fc35617d..41c2ef5d6fd0 100644
--- a/pkgs/development/ocaml-modules/ubase/default.nix
+++ b/pkgs/development/ocaml-modules/ubase/default.nix
@@ -21,7 +21,7 @@ buildDunePackage rec {
 
   meta = {
     description = "Remove accents from utf8 strings";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.lgpl3Plus;
     homepage = "https://github.com/sanette/ubase";
     maintainers = with lib.maintainers; [ mrdev023 ];
   };
