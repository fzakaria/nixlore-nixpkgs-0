From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains.pycharm: 2026.2.4 -> 2026.3
Date: Sat, 07 Nov 2026 13:14:31 +0000
Message-ID: <584477.patch.d1361a64c604@nixpkgs.nixlore.dev>
In-Reply-To: <584477@nixpkgs.nixlore.dev>
References: <584477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584477/commits/d1361a64c604272097c31b1dfa13ac15c667e25a
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Package renamed on master
---
 .../editors/jetbrains/ides/pycharm.nix        | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
index 135b24c71753..3e6aaf4b6c50 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
@@ -13,20 +13,20 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/python/pycharm-2026.2.4.tar.gz";
-      hash = "sha256-h9Oa4RJfcpjo+MS5aqyDYEPrFQU/jcXXxSNW6qtXYqg=";
+      url = "https://download.jetbrains.com/python/pycharm-2026.3.tar.gz";
+      hash = "sha256-cNRI7hqipgI0phNbfvmvZAP7aRwmRGET1YfM7gb2uBM=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/python/pycharm-2026.2.4-aarch64.tar.gz";
-      hash = "sha256-nOBqlVHhfGildB7nCuQgPcxTCTX6XhBd8XHWAOVaK78=";
+      url = "https://download.jetbrains.com/python/pycharm-2026.3-aarch64.tar.gz";
+      hash = "sha256-ETt3MXmQW9VBOkN82h5InPsnlO3+kkU4H9LfZfp2ohM=";
     };
     x86_64-darwin = {
-      url = "https://download.jetbrains.com/python/pycharm-2026.2.4.dmg";
-      hash = "sha256-MNPqlz6UZATWCq6xeJWTo2mn8ZLsAYZbFLoFovd2MPg=";
+      url = "https://download.jetbrains.com/python/pycharm-2026.3.dmg";
+      hash = "sha256-KzDhytw5HE55Yg7H0tSI7QvXnQBFokapolY1pL9GMLU=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/python/pycharm-2026.2.4-aarch64.dmg";
-      hash = "sha256-Vf0CR7kDu22nmj2hv0fawZ2svS9qvE/H34Dl2qps3xg=";
+      url = "https://download.jetbrains.com/python/pycharm-2026.3-aarch64.dmg";
+      hash = "sha256-akuieJnY/2RivsDoSqglGBDRUSFWQ+82gGzUf5yJ3zI=";
     };
   };
   # update-script-end: urls
@@ -40,8 +40,8 @@ in
   product = "PyCharm";
 
   # update-script-start: version
-  version = "2026.2.4";
-  buildNumber = "262.11879.98";
+  version = "2026.3";
+  buildNumber = "263.7307.206";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
