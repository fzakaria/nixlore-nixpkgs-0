From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.coin: 0.1.4 -> 0.1.5
Date: Mon, 12 Jan 2026 20:03:07 +0000
Message-ID: <479463.patch.e7ccc6fa3490@nixpkgs.nixlore.dev>
In-Reply-To: <479463@nixpkgs.nixlore.dev>
References: <479463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479463/commits/e7ccc6fa3490786875bcf108e5ed02c0dac2c2e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/coin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/coin/default.nix b/pkgs/development/ocaml-modules/coin/default.nix
index 50b309d26f0e..c739da475c42 100644
--- a/pkgs/development/ocaml-modules/coin/default.nix
+++ b/pkgs/development/ocaml-modules/coin/default.nix
@@ -9,12 +9,12 @@
 
 buildDunePackage (finalAttrs: {
   pname = "coin";
-  version = "0.1.4";
+  version = "0.1.5";
   minimalOCamlVersion = "4.03";
 
   src = fetchurl {
     url = "https://github.com/mirage/coin/releases/download/v${finalAttrs.version}/coin-${finalAttrs.version}.tbz";
-    sha256 = "sha256:0069qqswd1ik5ay3d5q1v1pz0ql31kblfsnv0ax0z8jwvacp3ack";
+    sha256 = "sha256:sha256-z2WzQ7zUFmZJTUqygTHguud6+NAcp36WubHbILXGR9g=";
   };
 
   postPatch = ''
