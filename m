From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colormath: 3.0.0-unstable-2021-04-17 -> 3.0.0
Date: Sat, 05 Sep 2026 10:37:28 +0000
Message-ID: <560153.patch.958948628782@nixpkgs.nixlore.dev>
In-Reply-To: <560153@nixpkgs.nixlore.dev>
References: <560153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560153/commits/9589486287824bb48f4fa1f25eb5baa53b10e445
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colormath/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/colormath/default.nix b/pkgs/development/python-modules/colormath/default.nix
index b52b7ae1c2cd..655848f6a86a 100644
--- a/pkgs/development/python-modules/colormath/default.nix
+++ b/pkgs/development/python-modules/colormath/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   # Switch to unstable which fixes an deprecation issue with newer numpy
   # versions, should be included in versions > 3.0
   # https://github.com/gtaylor/python-colormath/issues/104
-  version = "3.0.0-unstable-2021-04-17";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
