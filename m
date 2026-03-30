From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scim2-server: 0.1.8 -> 0.1.9
Date: Mon, 30 Mar 2026 06:59:59 +0000
Message-ID: <504911.patch.82e81effd7c1@nixpkgs.nixlore.dev>
In-Reply-To: <504911@nixpkgs.nixlore.dev>
References: <504911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504911/commits/82e81effd7c1d4fd83c6d9247184ab25b4c1a754
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scim2-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-server/default.nix b/pkgs/development/python-modules/scim2-server/default.nix
index 540e9230b943..12fe4d1951c3 100644
--- a/pkgs/development/python-modules/scim2-server/default.nix
+++ b/pkgs/development/python-modules/scim2-server/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "scim2-server";
-  version = "0.1.8";
+  version = "0.1.9";
 
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "python-scim";
     repo = "scim2-server";
     tag = version;
-    hash = "sha256-7st/8KI8xWDkeUiID6TUKFdc2U8uFWe+xDUFbe9w22M=";
+    hash = "sha256-wXs7E+7jke2y7Rndek4mj7jdhizNJPHpd16DafaY5+w=";
   };
 
   postPatch = ''
