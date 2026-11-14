From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.mf2py: 2.0.1 -> 2.0.2
Date: Sat, 14 Nov 2026 16:29:24 +0000
Message-ID: <588260.patch.23f2301ca36b@nixpkgs.nixlore.dev>
In-Reply-To: <588260@nixpkgs.nixlore.dev>
References: <588260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588260/commits/23f2301ca36bdc55d81882b6687f11b8c521e149
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fdb0aa8076a611a7b5c53c6848e8598c225fe151)
---
 pkgs/development/python-modules/mf2py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mf2py/default.nix b/pkgs/development/python-modules/mf2py/default.nix
index 450fc225a1f3..7d255819004c 100644
--- a/pkgs/development/python-modules/mf2py/default.nix
+++ b/pkgs/development/python-modules/mf2py/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mf2py";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microformats";
     repo = "mf2py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mhJ+s1rtXEJ6DqVmiyWNEK+3cdDLpR63Q4QGmD9wVio=";
+    hash = "sha256-kj8A4X/wb8FqYwz7xLFBqRGguWMPM/svHSSlclNFpMI=";
   };
 
   nativeBuildInputs = [ poetry-core ];
