From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webstorm: 2026.2.0.1 -> 2026.2.3
Date: Tue, 06 Oct 2026 03:48:21 +0000
Message-ID: <570738.patch.5e03e56b28e1@nixpkgs.nixlore.dev>
In-Reply-To: <570738@nixpkgs.nixlore.dev>
References: <570738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570738/commits/5e03e56b28e12a6d6b6150f6266782c2c3136f00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webstorm/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/we/webstorm/package.nix b/pkgs/by-name/we/webstorm/package.nix
index 4129e38dfd24..fce3d4c2bf05 100644
--- a/pkgs/by-name/we/webstorm/package.nix
+++ b/pkgs/by-name/we/webstorm/package.nix
@@ -14,16 +14,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1.tar.gz";
-      hash = "sha256-FEe4EDYWJwGt5hEdbf0A6g2+ZyIrX4ztzQYmZe5GZPg=";
+      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.3.tar.gz";
+      hash = "sha256-Pil0HAZ5nWYJxtH/ffcgytc820eCWHkJGld+1JbNALA=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1-aarch64.tar.gz";
-      hash = "sha256-pt1MwGNXHT1QlePbVdtkwtYpenKlf53DGDG24+PM9tc=";
+      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.3-aarch64.tar.gz";
+      hash = "sha256-shyFM15OhASoJ5dQ5p/4v1cdAPEuu/k0trI59bzG1mQ=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.0.1-aarch64.dmg";
-      hash = "sha256-WtvL7DLrchsKlMPrsYeluxoPo/sXBaUw0WO1mlxtHkc=";
+      url = "https://download.jetbrains.com/webstorm/WebStorm-2026.2.3-aarch64.dmg";
+      hash = "sha256-IYSIGtQTQ4h/fOmjVgfbSxzJnD2SVhT1QnKH4k9W+nI=";
     };
   };
   # update-script-end: urls
@@ -37,8 +37,8 @@ jetbrains.mkJetBrainsProduct {
   product = "WebStorm";
 
   # update-script-start: version
-  version = "2026.2.0.1";
-  buildNumber = "262.8665.341";
+  version = "2026.2.3";
+  buildNumber = "262.10968.77";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
