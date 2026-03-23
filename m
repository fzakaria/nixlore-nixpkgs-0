From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lmstudio: 1.5.0 -> 1.6.0b1
Date: Mon, 23 Mar 2026 07:28:18 +0000
Message-ID: <502456.patch.f1b7b10d2908@nixpkgs.nixlore.dev>
In-Reply-To: <502456@nixpkgs.nixlore.dev>
References: <502456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502456/commits/f1b7b10d29087036f27b530011cccbfa8914bd75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmstudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lmstudio/default.nix b/pkgs/development/python-modules/lmstudio/default.nix
index 10fce8805d42..cdf9593bf631 100644
--- a/pkgs/development/python-modules/lmstudio/default.nix
+++ b/pkgs/development/python-modules/lmstudio/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lmstudio";
-  version = "1.5.0";
+  version = "1.6.0b1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmstudio-ai";
     repo = "lmstudio-python";
     tag = finalAttrs.version;
-    hash = "sha256-3LOoCWoQ7eXRPXHRio9Rtle07HcV3ZrWkrtVVY6mvfI=";
+    hash = "sha256-QJNVlkSmwinoJ/cMCDpYzYDmd6Q8AGiLHHdk36Fqtk8=";
   };
 
   build-system = [
