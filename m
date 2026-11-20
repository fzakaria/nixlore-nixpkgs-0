From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xgrammar: 0.2.8 -> 0.2.9
Date: Fri, 20 Nov 2026 04:01:36 +0000
Message-ID: <590729.patch.d17dc373e68d@nixpkgs.nixlore.dev>
In-Reply-To: <590729@nixpkgs.nixlore.dev>
References: <590729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590729/commits/d17dc373e68df15a008d63662ce95bab997534fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgrammar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index e0a9f6a924e9..df26f1419ece 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xgrammar";
-  version = "0.2.8";
+  version = "0.2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
     repo = "xgrammar";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Ff/CLdSjq8ammfci+Eu9hY4433e7csf8EeGu2X9B2rI=";
+    hash = "sha256-XqNH4UU76Obk9p/KjoUOT9EKKsiJoSCQRuJ7vFBud5s=";
   };
 
   build-system = [
