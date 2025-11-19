From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.lun: 0.0.1 -> 0.0.2
Date: Wed, 19 Nov 2025 20:20:38 +0000
Message-ID: <463278.patch.e94a20f277f2@nixpkgs.nixlore.dev>
In-Reply-To: <463278@nixpkgs.nixlore.dev>
References: <463278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463278/commits/e94a20f277f289fb40d18e0de169f63f5ba77876
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lun/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lun/default.nix b/pkgs/development/ocaml-modules/lun/default.nix
index 5e1e32178f5e..22c8fc3d864c 100644
--- a/pkgs/development/ocaml-modules/lun/default.nix
+++ b/pkgs/development/ocaml-modules/lun/default.nix
@@ -6,13 +6,13 @@
 
 buildDunePackage rec {
   pname = "lun";
-  version = "0.0.1";
+  version = "0.0.2";
 
   minimalOCamlVersion = "4.12.0";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/lun/releases/download/v${version}/lun-${version}.tbz";
-    hash = "sha256-zKi63/g7Rw/c+xhAEW+Oim8suGzeL0TtKM8my/aSp5M=";
+    hash = "sha256-1oqjTXY+/jJT1uQOV6iiK9qV9DAmERYsL2BtentmB8I=";
   };
 
   meta = {
