From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kagglesdk: 0.1.37 -> 0.1.38
Date: Wed, 18 Nov 2026 16:17:31 +0000
Message-ID: <589980.patch.1b13a5f72835@nixpkgs.nixlore.dev>
In-Reply-To: <589980@nixpkgs.nixlore.dev>
References: <589980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589980/commits/1b13a5f72835b5f9d6dff91547708d289095751a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kagglesdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kagglesdk/default.nix b/pkgs/development/python-modules/kagglesdk/default.nix
index 8e411631346a..6bc69606ef93 100644
--- a/pkgs/development/python-modules/kagglesdk/default.nix
+++ b/pkgs/development/python-modules/kagglesdk/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kagglesdk";
-  version = "0.1.37";
+  version = "0.1.38";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
     repo = "kaggle-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R88x9jlvY2UIksiDjgQJHvb+dpkda1GPYwEh9KWkZi4=";
+    hash = "sha256-1oTqbaOZr/p7JC3BLdYPD/tUkV9TIsztQXF2/rJ5P+4=";
   };
 
   build-system = [
