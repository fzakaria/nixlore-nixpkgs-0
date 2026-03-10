From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onepassword-sdk: 0.4.0 -> 0.5.0
Date: Tue, 10 Mar 2026 16:31:10 +0000
Message-ID: <498584.patch.5622747308fb@nixpkgs.nixlore.dev>
In-Reply-To: <498584@nixpkgs.nixlore.dev>
References: <498584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498584/commits/5622747308fb1cba5667442e768d6e14a9c26fcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onepassword-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onepassword-sdk/default.nix b/pkgs/development/python-modules/onepassword-sdk/default.nix
index 9b2538dd873d..7c4b3b3b49ed 100644
--- a/pkgs/development/python-modules/onepassword-sdk/default.nix
+++ b/pkgs/development/python-modules/onepassword-sdk/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onepassword-sdk";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "1Password";
     repo = "onepassword-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mMmHC5zBY1w+Y+NAZJkP7m1CqErwCv2bMNAo1TTNm6E=";
+    hash = "sha256-+8JH4TSIDasJzmFootoolNpMCSPS/yM2vm7GuDthnrw=";
   };
 
   build-system = [
