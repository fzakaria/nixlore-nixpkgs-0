From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bitv: 2.0 -> 2.1
Date: Thu, 28 Aug 2025 00:38:42 +0000
Message-ID: <437728.patch.fded7aa574e4@nixpkgs.nixlore.dev>
In-Reply-To: <437728@nixpkgs.nixlore.dev>
References: <437728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437728/commits/fded7aa574e41012598055d117c8f6351ab227a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bitv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bitv/default.nix b/pkgs/development/ocaml-modules/bitv/default.nix
index fa8444261740..1fcc54f753ed 100644
--- a/pkgs/development/ocaml-modules/bitv/default.nix
+++ b/pkgs/development/ocaml-modules/bitv/default.nix
@@ -6,14 +6,14 @@
 
 buildDunePackage rec {
   pname = "bitv";
-  version = "2.0";
+  version = "2.1";
   minimalOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "backtracking";
     repo = "bitv";
     tag = version;
-    hash = "sha256-llfbdrvxrz6323G2LBAtKaXOrHQriFzaz3ulvFVhH6s=";
+    hash = "sha256-jlpVMqYOiKxoU6wuVeYlOC5wRtF4aakljKpop6dfu8w=";
   };
 
   meta = {
