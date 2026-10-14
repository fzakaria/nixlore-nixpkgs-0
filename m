From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.manimpango: 0.6.1 -> 0.7.0
Date: Wed, 14 Oct 2026 16:21:06 +0000
Message-ID: <574051.patch.1a542b184523@nixpkgs.nixlore.dev>
In-Reply-To: <574051@nixpkgs.nixlore.dev>
References: <574051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574051/commits/1a542b1845239c130095f2f654c60017ff571f1f
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manimpango/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
index 78ecd825ec38..2f2ba598a4e0 100644
--- a/pkgs/development/python-modules/manimpango/default.nix
+++ b/pkgs/development/python-modules/manimpango/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "manimpango";
-  version = "0.6.1";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ManimCommunity";
     repo = "manimpango";
     tag = "v${version}";
-    hash = "sha256-8eQmhVsW440/zxOwjngnPTGT7iFbdSvBV7tnI332piE=";
+    hash = "sha256-AGqFMJ6WiUNBq/b/JvnA3RgpHF7quoZTSp+v4WJ89A4=";
   };
 
   postPatch = ''
@@ -52,6 +52,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/ManimCommunity/ManimPango";
     changelog = "https://github.com/ManimCommunity/ManimPango/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emilytrau ];
+    maintainers = with lib.maintainers; [
+      emilytrau
+      haansn08
+    ];
   };
 }
