From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shiboken6: 6.10.0 -> 6.10.1
Date: Wed, 01 Oct 2025 07:09:57 +0000
Message-ID: <447659.patch.0084d042d30d@nixpkgs.nixlore.dev>
In-Reply-To: <447659@nixpkgs.nixlore.dev>
References: <447659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447659/commits/0084d042d30d39b4ef83ddd99b3179c8fc9dde75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index 0267a3ad2974..ef49193edaae 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -13,12 +13,12 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "shiboken6";
-  version = "6.10.0";
+  version = "6.10.1";
 
   src = fetchgit {
     url = "https://code.qt.io/pyside/pyside-setup.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zJV4rrqr2bzWFEG1CWOI+y6wbfQDvWAst6T3aSssj6M=";
+    hash = "sha256-cX9j6EIRUVsdNIDwLcrNoz5RY0MzamGDTdMAy3/uSp4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/sources/shiboken6";
