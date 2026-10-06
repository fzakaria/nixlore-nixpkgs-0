From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datagrip: 2026.2.2 -> 2026.2.6
Date: Tue, 06 Oct 2026 03:57:09 +0000
Message-ID: <570741.patch.d81c587c2c98@nixpkgs.nixlore.dev>
In-Reply-To: <570741@nixpkgs.nixlore.dev>
References: <570741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570741/commits/d81c587c2c98362ce866429f6ca9a0ad0d38c1b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datagrip/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/da/datagrip/package.nix b/pkgs/by-name/da/datagrip/package.nix
index d040d2c2857c..d4b42afe21da 100644
--- a/pkgs/by-name/da/datagrip/package.nix
+++ b/pkgs/by-name/da/datagrip/package.nix
@@ -13,16 +13,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.2.tar.gz";
-      hash = "sha256-RyzXihbj7vmROdfByTmwkljqSHxdFcd+aa2GAA+Rrjs=";
+      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.6.tar.gz";
+      hash = "sha256-cybg7kTklbnJLAmuNvU9Cmk0fezCMzGIjOyFpkhs0S0=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.2-aarch64.tar.gz";
-      hash = "sha256-wVkVg0SeB0cf5ad2mt5nsPPg98tbMbCXQPEoFWQdK6U=";
+      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.6-aarch64.tar.gz";
+      hash = "sha256-/0Y+l9ct/Zd8SwvD+glkPyaNHBFHGwPyKXsdfsiFC50=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.2-aarch64.dmg";
-      hash = "sha256-EdZcvRD7rU7hfR4tYZrmUCC/tLfdC1eX+UZ/5wFwqqE=";
+      url = "https://download.jetbrains.com/datagrip/datagrip-2026.2.6-aarch64.dmg";
+      hash = "sha256-z592LjsbyALA8JYhXTDKz+OHj6SOEiM8va9plYjH27I=";
     };
   };
   # update-script-end: urls
@@ -36,8 +36,8 @@ jetbrains.mkJetBrainsProduct {
   product = "DataGrip";
 
   # update-script-start: version
-  version = "2026.2.2";
-  buildNumber = "262.9437.70";
+  version = "2026.2.6";
+  buildNumber = "262.10968.148";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
