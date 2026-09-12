From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plum-dispatch: 2.9.0 -> 2.10.1
Date: Sat, 12 Sep 2026 14:43:27 +0000
Message-ID: <562611.patch.b4e6fdb3447d@nixpkgs.nixlore.dev>
In-Reply-To: <562611@nixpkgs.nixlore.dev>
References: <562611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562611/commits/b4e6fdb3447d9417ea0a241bbc846b7390b7e063
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plum-dispatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plum-dispatch/default.nix b/pkgs/development/python-modules/plum-dispatch/default.nix
index ce871ac73b9a..6043b2e9fbf8 100644
--- a/pkgs/development/python-modules/plum-dispatch/default.nix
+++ b/pkgs/development/python-modules/plum-dispatch/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plum-dispatch";
-  version = "2.9.0";
+  version = "2.10.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "beartype";
     repo = "plum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oQTM2Op/ymNYu0yCOADI9Is2RutwF+AYmhMLAkMe87s=";
+    hash = "sha256-xlwGNYug2S/oqNfp4r4eZKePP7yCXxxrYJ4/oavVxdM=";
   };
 
   build-system = [
