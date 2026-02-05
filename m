From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.zope-security: 8.1 -> 8.3
Date: Thu, 05 Feb 2026 01:24:01 +0000
Message-ID: <487095.patch.a004495b93e8@nixpkgs.nixlore.dev>
In-Reply-To: <487095@nixpkgs.nixlore.dev>
References: <487095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487095/commits/a004495b93e842527dbb04f2efbaced3075c55e1
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zopefoundation/zope.security/blob/8.3/CHANGES.rst

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/zope-security/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-security/default.nix b/pkgs/development/python-modules/zope-security/default.nix
index 85af161d7004..ddaef9faf04a 100644
--- a/pkgs/development/python-modules/zope-security/default.nix
+++ b/pkgs/development/python-modules/zope-security/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "zope-security";
-  version = "8.1";
+  version = "8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.security";
     tag = version;
-    hash = "sha256-qik1tuH0w0W21Md6YXc5csCbMrFifxaJvGgi2nB4FrI=";
+    hash = "sha256-iSWSBjtJe4iEvm+VUEWDvRCBdRz1R6m9mlfPLwh01Sk=";
   };
 
   postPatch = ''
