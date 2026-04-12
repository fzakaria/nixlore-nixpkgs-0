From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tsdl-ttf: 0.6 -> 0.7
Date: Sun, 12 Apr 2026 00:34:38 +0000
Message-ID: <509139.patch.b68c9a45c2db@nixpkgs.nixlore.dev>
In-Reply-To: <509139@nixpkgs.nixlore.dev>
References: <509139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509139/commits/b68c9a45c2db6dbdf9f6307849ab175ae64005cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tsdl-ttf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tsdl-ttf/default.nix b/pkgs/development/ocaml-modules/tsdl-ttf/default.nix
index e885d2ce8566..923ab82a764e 100644
--- a/pkgs/development/ocaml-modules/tsdl-ttf/default.nix
+++ b/pkgs/development/ocaml-modules/tsdl-ttf/default.nix
@@ -10,7 +10,7 @@
 
 buildDunePackage rec {
   pname = "tsdl-ttf";
-  version = "0.6";
+  version = "0.7";
 
   duneVersion = "3";
 
@@ -18,7 +18,7 @@ buildDunePackage rec {
     owner = "sanette";
     repo = pname;
     rev = version;
-    hash = "sha256-1MGbsekaBoCz4vAwg+Dfzsl0xUKgs8dUEr+OpLopnig=";
+    hash = "sha256-ElEZG4btWa9zKEJxYTiiPeTD+neJZlnqBunPgSyK1kI=";
   };
 
   buildInputs = [
