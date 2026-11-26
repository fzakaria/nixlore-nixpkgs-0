From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.theben-conexa-smgw: 0.4.3 -> 0.4.4
Date: Thu, 26 Nov 2026 20:01:13 +0000
Message-ID: <593808.patch.14018a386fe5@nixpkgs.nixlore.dev>
In-Reply-To: <593808@nixpkgs.nixlore.dev>
References: <593808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593808/commits/14018a386fe53f458fe3b5a96f47d3f1aff76660
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/theben-conexa-smgw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/theben-conexa-smgw/default.nix b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
index 75afc5887fb4..cb3ccde66653 100644
--- a/pkgs/development/python-modules/theben-conexa-smgw/default.nix
+++ b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "theben-conexa-smgw";
-  version = "0.4.3";
+  version = "0.4.4";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "michael.dluhosch";
     repo = "theben-conexa-smgw";
     tag = finalAttrs.version;
-    hash = "sha256-J3jM54kqXV0FywkxyjaGBVYY8duDYAVoY/MJg3C03qU=";
+    hash = "sha256-tYi5ZDSy52+0UCT49ATeTknxDDsNFf6aqwiwpMJUI7U=";
   };
 
   build-system = [
