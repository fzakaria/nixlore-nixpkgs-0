From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kagglesdk: 0.1.38 -> 0.1.39
Date: Wed, 09 Dec 2026 23:36:00 +0000
Message-ID: <600093.patch.7fcc60af0e72@nixpkgs.nixlore.dev>
In-Reply-To: <600093@nixpkgs.nixlore.dev>
References: <600093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600093/commits/7fcc60af0e7268f031420390ebff2df005b274e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kagglesdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kagglesdk/default.nix b/pkgs/development/python-modules/kagglesdk/default.nix
index 6bc69606ef93..10ecd533c2e5 100644
--- a/pkgs/development/python-modules/kagglesdk/default.nix
+++ b/pkgs/development/python-modules/kagglesdk/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kagglesdk";
-  version = "0.1.38";
+  version = "0.1.39";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
     repo = "kaggle-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1oTqbaOZr/p7JC3BLdYPD/tUkV9TIsztQXF2/rJ5P+4=";
+    hash = "sha256-mEAfsHhN+xPW0gMxw+U19MGrUE6nHFYm9ScKLDwyPkw=";
   };
 
   build-system = [
