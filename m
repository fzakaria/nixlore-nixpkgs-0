From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-verify-examples: 6.0.3 -> 6.1.0
Date: Wed, 02 Dec 2026 12:24:09 +0000
Message-ID: <596580.patch.c375bd979e09@nixpkgs.nixlore.dev>
In-Reply-To: <596580@nixpkgs.nixlore.dev>
References: <596580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596580/commits/c375bd979e0978eef94e215c5e76ca7c798fac2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elm/packages/elm-verify-examples/default.nix     |  2 +-
 .../elm/packages/elm-verify-examples/elm-srcs.nix    | 12 ------------
 2 files changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix b/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
index 4952acad516d..51fdfb897b1b 100644
--- a/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "elm-verify-examples";
-  version = "6.0.3";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "stoeffel";
diff --git a/pkgs/development/compilers/elm/packages/elm-verify-examples/elm-srcs.nix b/pkgs/development/compilers/elm/packages/elm-verify-examples/elm-srcs.nix
index 127f9edad352..34ac3fbf6edc 100644
--- a/pkgs/development/compilers/elm/packages/elm-verify-examples/elm-srcs.nix
+++ b/pkgs/development/compilers/elm/packages/elm-verify-examples/elm-srcs.nix
@@ -1,60 +1,48 @@
 {
-
   "elm-community/list-extra" = {
     sha256 = "02grd0p5hc2gvdy4n723d1s28pm1grn95jrzic6jcgb26qh16vcc";
     version = "8.7.0";
   };
-
   "elm/browser" = {
     sha256 = "0nagb9ajacxbbg985r4k9h0jadqpp0gp84nm94kcgbr5sf8i9x13";
     version = "1.0.2";
   };
-
   "elm/core" = {
     sha256 = "19w0iisdd66ywjayyga4kv2p1v9rxzqjaxhckp8ni6n8i0fb2dvf";
     version = "1.0.5";
   };
-
   "elm/html" = {
     sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
     version = "1.0.0";
   };
-
   "elm/json" = {
     sha256 = "0kjwrz195z84kwywaxhhlnpl3p251qlbm5iz6byd6jky2crmyqyh";
     version = "1.1.3";
   };
-
   "elm/regex" = {
     sha256 = "0lijsp50w7n1n57mjg6clpn9phly8vvs07h0qh2rqcs0f1jqvsa2";
     version = "1.0.0";
   };
-
   "elm/time" = {
     sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
     version = "1.0.0";
   };
-
   "elm/url" = {
     sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
     version = "1.0.0";
   };
-
   "elm/virtual-dom" = {
     sha256 = "1yvb8px2z62xd578ag2q0r5hd1vkz9y7dfkx05355iiy1d7jwq4v";
     version = "1.0.3";
   };
-
   "elm-explorations/test" = {
     sha256 = "0q3bplgdd2q0zkfcbfjr44mm7ip98ijqarzzsq0kg4hvysdhhzgs";
     version = "2.1.2";
   };
-
   "elm/bytes" = {
     sha256 = "02ywbf52akvxclpxwj9n04jydajcbsbcbsnjs53yjc5lwck3abwj";
     version = "1.0.8";
   };
-
   "elm/random" = {
     sha256 = "138n2455wdjwa657w6sjq18wx2r0k60ibpc4frhbqr50sncxrfdl";
     version = "1.0.0";
