From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmake2cmake: 1.0.7 -> 1.0.8
Date: Sun, 11 Jan 2026 21:44:50 +0000
Message-ID: <479158.patch.13605dbdaaac@nixpkgs.nixlore.dev>
In-Reply-To: <479158@nixpkgs.nixlore.dev>
References: <479158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479158/commits/13605dbdaaacd73869db7e86f8f54310edff1be5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qmake2cmake/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/qmake2cmake/default.nix b/pkgs/tools/misc/qmake2cmake/default.nix
index 99d9a8120c94..f81f93f11d5c 100644
--- a/pkgs/tools/misc/qmake2cmake/default.nix
+++ b/pkgs/tools/misc/qmake2cmake/default.nix
@@ -12,15 +12,16 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "qmake2cmake";
-  version = "1.0.7";
+  version = "1.0.8";
   pyproject = true;
 
   src = fetchgit {
     url = "https://codereview.qt-project.org/qt/qmake2cmake";
-    tag = "v${version}";
-    hash = "sha256-Y1HU4bNZY0b1C8HIX43AR24zoIyTEgkVXpnweEBlOYk=";
+    # v1.0.8 is untagged
+    rev = "2ae9ac3a5a657f58d7eea0824ead217e495d048b";
+    hash = "sha256-LLP/sdFNsBYrz9gAh76QymtK71T+ZyknTGJiHGJnanU=";
   };
 
   patches = [
