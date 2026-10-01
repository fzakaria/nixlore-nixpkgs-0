From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pymavlink: 2.4.49 -> 2.4.50
Date: Thu, 01 Oct 2026 22:55:24 +0000
Message-ID: <569217.patch.dca53e75c239@nixpkgs.nixlore.dev>
In-Reply-To: <569217@nixpkgs.nixlore.dev>
References: <569217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569217/commits/dca53e75c239d07e532a885b519d57eb1279873c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymavlink/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymavlink/default.nix b/pkgs/development/python-modules/pymavlink/default.nix
index ad9077414616..4459d087f65b 100644
--- a/pkgs/development/python-modules/pymavlink/default.nix
+++ b/pkgs/development/python-modules/pymavlink/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "pymavlink";
-  version = "2.4.49";
+  version = "2.4.50";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-188Q1VktA4oYqpcnERd+u4i+IUPvzCWN9jCwUT6dosI=";
+    hash = "sha256-jWWosFspcbq+70tsp0okenInb2L3VZRmxk6W7OfxAGI=";
   };
 
   build-system = [
