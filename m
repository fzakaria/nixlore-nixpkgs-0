From: "ktechmidas" <daniel@ktechmidas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lug-helper: 4.2 -> 4.4
Date: Thu, 28 Aug 2025 12:37:37 +0000
Message-ID: <437902.patch.7f275e7c8537@nixpkgs.nixlore.dev>
In-Reply-To: <437902@nixpkgs.nixlore.dev>
References: <437902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437902/commits/7f275e7c8537f816923ae58238592eb613ce4fd0
X-GitHub-Login: ktechmidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lug-helper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lug-helper/package.nix b/pkgs/by-name/lu/lug-helper/package.nix
index c2586c8fe782..a5eb885d428e 100644
--- a/pkgs/by-name/lu/lug-helper/package.nix
+++ b/pkgs/by-name/lu/lug-helper/package.nix
@@ -15,12 +15,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   name = "lug-helper";
-  version = "4.2";
+  version = "4.4";
   src = fetchFromGitHub {
     owner = "starcitizen-lug";
     repo = "lug-helper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W8GwDXYHfGdruAMdBei53V5UPYE6yks0+FW48pARknY=";
+    hash = "sha256-wYNYgwcves9nmUccDQPGekVt3BIB4QE/t6l9vUwXYUs=";
   };
 
   buildInputs = [
