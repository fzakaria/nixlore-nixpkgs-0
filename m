From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-runtime: 4.10.2 -> 4.11.2
Date: Sun, 12 Oct 2025 03:56:23 +0000
Message-ID: <451222.patch.113cb6942615@nixpkgs.nixlore.dev>
In-Reply-To: <451222@nixpkgs.nixlore.dev>
References: <451222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451222/commits/113cb6942615c0647321aa74c2ca0fa02a284a9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage/runtime.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage/runtime.nix b/pkgs/development/ocaml-modules/mirage/runtime.nix
index 002ab19e65b8..7a45062839bf 100644
--- a/pkgs/development/ocaml-modules/mirage/runtime.nix
+++ b/pkgs/development/ocaml-modules/mirage/runtime.nix
@@ -11,10 +11,10 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mirage-runtime";
-  version = "4.10.2";
+  version = "4.11.2";
   src = fetchurl {
     url = "https://github.com/mirage/mirage/releases/download/v${finalAttrs.version}/mirage-${finalAttrs.version}.tbz";
-    hash = "sha256:4184cbc7e51b0dcdcf4345c98818c34129ff42879ef091e54849faa57b29d397";
+    hash = "sha256:sha256-LL15JPgtha2O1rqy+NyV5r0VpyNTIZO1avAYE6sgsac=";
   };
 
   minimalOCamlVersion = "4.08";
