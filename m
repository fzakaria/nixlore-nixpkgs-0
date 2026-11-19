From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.evohome-async: 3.1.0 -> 3.4.0
Date: Thu, 19 Nov 2026 21:36:52 +0000
Message-ID: <590615.patch.e38519972e8f@nixpkgs.nixlore.dev>
In-Reply-To: <590615@nixpkgs.nixlore.dev>
References: <590615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590615/commits/e38519972e8f7c61cbab8a920ba8405804351d9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evohome-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/evohome-async/default.nix b/pkgs/development/python-modules/evohome-async/default.nix
index 69b30b725633..154c381e5e11 100644
--- a/pkgs/development/python-modules/evohome-async/default.nix
+++ b/pkgs/development/python-modules/evohome-async/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "evohome-async";
-  version = "3.1.0";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "evohome-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NoaW5wSOdYcWXPuK/mqSwaVoeh8N0uyNw08ih/729WM=";
+    hash = "sha256-H5tc9Qx4+SgBCOB+KxqPGqo6uNmAtBJ4zXv5htX1APY=";
   };
 
   pythonRelaxDeps = [ "aiohttp" ];
