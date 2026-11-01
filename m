From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.extract-msg: 0.57.0 -> 0.58.1
Date: Sun, 01 Nov 2026 22:06:57 +0000
Message-ID: <581974.patch.b749d6d07edf@nixpkgs.nixlore.dev>
In-Reply-To: <581974@nixpkgs.nixlore.dev>
References: <581974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581974/commits/b749d6d07edf880b412819d713fd6709c364483e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/extract-msg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
index 0fa25059e57d..3dca9c907993 100644
--- a/pkgs/development/python-modules/extract-msg/default.nix
+++ b/pkgs/development/python-modules/extract-msg/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "extract-msg";
-  version = "0.57.0";
+  version = "0.58.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TeamMsgExtractor";
     repo = "msg-extractor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CAj6plqIdMh5iUv9Hf/slZBu0A3B4gB9U/s3JnIv/0A=";
+    hash = "sha256-ctI+f8tHgHO2jr5NZBbQRoYCNkNlNmVT2kXd8NAxwEw=";
   };
 
   pythonRelaxDeps = [
