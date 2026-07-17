From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yaswfp: fix version scheme
Date: Fri, 17 Jul 2026 21:59:54 +0000
Message-ID: <543069.patch.3b2d7e437ca5@nixpkgs.nixlore.dev>
In-Reply-To: <543069@nixpkgs.nixlore.dev>
References: <543069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543069/commits/3b2d7e437ca5371427ac102da3784e87a4c882a6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yaswfp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yaswfp/default.nix b/pkgs/development/python-modules/yaswfp/default.nix
index 6ed211dd9a0b..6d0b1f447c34 100644
--- a/pkgs/development/python-modules/yaswfp/default.nix
+++ b/pkgs/development/python-modules/yaswfp/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yaswfp";
-  version = "0.9.3-unstable-20210331";
+  version = "0.9.3-unstable-2014-09-11";
   pyproject = true;
 
   __structuredAttrs = true;
