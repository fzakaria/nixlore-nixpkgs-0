From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.airos: 0.6.13 -> 0.6.14
Date: Mon, 16 Nov 2026 05:47:12 +0000
Message-ID: <588907.patch.1a3b47eb76eb@nixpkgs.nixlore.dev>
In-Reply-To: <588907@nixpkgs.nixlore.dev>
References: <588907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588907/commits/1a3b47eb76ebec8e535a00314f230dcdf95a7a57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airos/default.nix b/pkgs/development/python-modules/airos/default.nix
index 3983c8a80d06..af067b580860 100644
--- a/pkgs/development/python-modules/airos/default.nix
+++ b/pkgs/development/python-modules/airos/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "airos";
-  version = "0.6.13";
+  version = "0.6.14";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "CoMPaTech";
     repo = "python-airos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GiAtW6wQvOuDT0+ZMeMcpnZDey7bkFzbh1Eo0b5Pth4=";
+    hash = "sha256-yPW1v5Lq1Ax3e3DTSajgB1NiCk7HByjCYXs7m9uQRb8=";
   };
 
   build-system = [ setuptools_80 ];
