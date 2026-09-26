From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby-mine: 2026.2 -> 2026.2.3
Date: Sat, 26 Sep 2026 00:59:01 +0000
Message-ID: <567019.patch.7a56a0418f4e@nixpkgs.nixlore.dev>
In-Reply-To: <567019@nixpkgs.nixlore.dev>
References: <567019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567019/commits/7a56a0418f4ef99f9d311d5de79e5429d5ab93d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruby-mine/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/ruby-mine/package.nix b/pkgs/by-name/ru/ruby-mine/package.nix
index 5bec5678faea..5d1f26fa0e33 100644
--- a/pkgs/by-name/ru/ruby-mine/package.nix
+++ b/pkgs/by-name/ru/ruby-mine/package.nix
@@ -14,16 +14,16 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.tar.gz";
-      hash = "sha256-k+T5QDCIcuqHWrjhoCGcym/Q9v4YBviacg9rnNFBIRM=";
+      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.3.tar.gz";
+      hash = "sha256-wOfrb2saU+kbomylvgH2YxBN+i9DbUzCq+xGvqJEMcw=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2-aarch64.tar.gz";
-      hash = "sha256-2T6thTMYAlfb6yJKbpuIyVtj7Af/P3AjQAVl16H35nM=";
+      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.3-aarch64.tar.gz";
+      hash = "sha256-UrGqkzYTzzjS8cVZF/SxEoQT5FgGj9fz6O8NyUDORCY=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2-aarch64.dmg";
-      hash = "sha256-rgskPMKLtgPpdSbbENJcE4g75VzqeWPLzxoXqzln67k=";
+      url = "https://download.jetbrains.com/ruby/RubyMine-2026.2.3-aarch64.dmg";
+      hash = "sha256-5PMBrgHCxq6N8F3BYX+3lbA3gn781IaKOowsO4XY4jI=";
     };
   };
   # update-script-end: urls
@@ -37,8 +37,8 @@ jetbrains.mkJetBrainsProduct {
   product = "RubyMine";
 
   # update-script-start: version
-  version = "2026.2";
-  buildNumber = "262.8665.308";
+  version = "2026.2.3";
+  buildNumber = "262.10968.66";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
