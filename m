From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.theben-conexa-smgw: 0.4.2 -> 0.4.3
Date: Tue, 03 Nov 2026 09:53:17 +0000
Message-ID: <582617.patch.b701ef2bb018@nixpkgs.nixlore.dev>
In-Reply-To: <582617@nixpkgs.nixlore.dev>
References: <582617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582617/commits/b701ef2bb01867672f650a12399e56818b2b5594
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/theben-conexa-smgw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/theben-conexa-smgw/default.nix b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
index 92f60a51f8a0..75afc5887fb4 100644
--- a/pkgs/development/python-modules/theben-conexa-smgw/default.nix
+++ b/pkgs/development/python-modules/theben-conexa-smgw/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "theben-conexa-smgw";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "michael.dluhosch";
     repo = "theben-conexa-smgw";
     tag = finalAttrs.version;
-    hash = "sha256-FglrhIpBtcFqlh5/rIXxOuDrvWJZsmYtIXYKFmRc6xw=";
+    hash = "sha256-J3jM54kqXV0FywkxyjaGBVYY8duDYAVoY/MJg3C03qU=";
   };
 
   build-system = [
