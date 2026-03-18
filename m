From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiledb: 2.30.0 -> 2.30.1
Date: Wed, 18 Mar 2026 11:12:54 +0000
Message-ID: <500991.patch.73204de528eb@nixpkgs.nixlore.dev>
In-Reply-To: <500991@nixpkgs.nixlore.dev>
References: <500991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500991/commits/73204de528eb0d1b65cf2da347221214ec86034d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiledb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index 5ce2f311116a..493291f0f33f 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -37,13 +37,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tiledb";
-  version = "2.30.0";
+  version = "2.30.1";
 
   src = fetchFromGitHub {
     owner = "TileDB-Inc";
     repo = "TileDB";
     tag = finalAttrs.version;
-    hash = "sha256-wzeWLwwsZXtrKsmlglZG7YvIki/ba7IwsDBq+40ltcg=";
+    hash = "sha256-LWFugQLdEvPfNPgbrpEsf1zR5Zed9Gm+BpipfGRg+vA=";
   };
 
   patches = [ ./0001-fix-cross-compilation-with-capnproto.patch ];
