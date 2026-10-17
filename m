From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uncalled-for: 0.4.0 -> 0.4.1
Date: Sat, 17 Oct 2026 22:13:08 +0000
Message-ID: <575421.patch.a869e93dfba1@nixpkgs.nixlore.dev>
In-Reply-To: <575421@nixpkgs.nixlore.dev>
References: <575421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575421/commits/a869e93dfba1a3479d0f0b8d78ec3afdf16f173a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uncalled-for/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uncalled-for/default.nix b/pkgs/development/python-modules/uncalled-for/default.nix
index c3550b749214..9e4b7ac627f4 100644
--- a/pkgs/development/python-modules/uncalled-for/default.nix
+++ b/pkgs/development/python-modules/uncalled-for/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uncalled-for";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
     owner = "chrisguidry";
     repo = "uncalled-for";
     tag = finalAttrs.version;
-    hash = "sha256-owpWPOV70z1NCpfVOGlyczfqrPR8Yyd7SUzY9wWZiXU=";
+    hash = "sha256-/gMOX+WYoQ+RlIOTHSY7X1DHwuTuHLGlGMO7TgTZTx8=";
   };
 
   build-system = [
