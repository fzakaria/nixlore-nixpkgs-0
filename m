From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] typstPackages: Inherit pname and version
Date: Wed, 17 Dec 2025 20:35:17 +0000
Message-ID: <471798.patch.59dd2f4a465c@nixpkgs.nixlore.dev>
In-Reply-To: <471798@nixpkgs.nixlore.dev>
References: <471798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471798/commits/59dd2f4a465ca59ff2bc4f85624b7374c320a574
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/build-universe-package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ty/typst/build-universe-package.nix b/pkgs/by-name/ty/typst/build-universe-package.nix
index a7628f6412dd..2912cb25727b 100644
--- a/pkgs/by-name/ty/typst/build-universe-package.nix
+++ b/pkgs/by-name/ty/typst/build-universe-package.nix
@@ -5,7 +5,6 @@
   typstPackages,
 }:
 lib.extendMkDerivation {
-  inheritFunctionArgs = false;
   constructDrv = buildTypstPackage;
 
   excludeDrvArgNames = [
