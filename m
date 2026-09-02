From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weheat: 2026.4.8 -> 2026.9.3
Date: Wed, 02 Sep 2026 15:25:17 +0000
Message-ID: <559186.patch.98bb3a75c155@nixpkgs.nixlore.dev>
In-Reply-To: <559186@nixpkgs.nixlore.dev>
References: <559186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559186/commits/98bb3a75c155e3901a7bec6256ee4f15549c3f00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weheat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/weheat/default.nix b/pkgs/development/python-modules/weheat/default.nix
index 778d70faf839..5882fc33c9cd 100644
--- a/pkgs/development/python-modules/weheat/default.nix
+++ b/pkgs/development/python-modules/weheat/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "weheat";
-  version = "2026.4.8";
+  version = "2026.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wefabricate";
     repo = "wh-python";
     tag = finalAttrs.version;
-    hash = "sha256-AJaGedI0ctp0TCgfjB9AkM+VH9zqTqosgWq4nskOMSo=";
+    hash = "sha256-0BAzFrIxPAP99C3urGSC0IUiWjtKj5ZcDEU4O90TYRA=";
   };
 
   build-system = [ setuptools ];
