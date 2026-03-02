From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onepassword-sdk: 0.4.0 -> 0.4.1b1
Date: Mon, 02 Mar 2026 11:39:31 +0000
Message-ID: <495804.patch.19bf0f1b9506@nixpkgs.nixlore.dev>
In-Reply-To: <495804@nixpkgs.nixlore.dev>
References: <495804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495804/commits/19bf0f1b95061eb22f6127827370dd129e2095fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onepassword-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onepassword-sdk/default.nix b/pkgs/development/python-modules/onepassword-sdk/default.nix
index 9b2538dd873d..4972b0dd9b0b 100644
--- a/pkgs/development/python-modules/onepassword-sdk/default.nix
+++ b/pkgs/development/python-modules/onepassword-sdk/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onepassword-sdk";
-  version = "0.4.0";
+  version = "0.4.1b1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "1Password";
     repo = "onepassword-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mMmHC5zBY1w+Y+NAZJkP7m1CqErwCv2bMNAo1TTNm6E=";
+    hash = "sha256-LY3+A0kmZm/FsthpY0A6pexVs9VekKqTKHs1iDa8R74=";
   };
 
   build-system = [
