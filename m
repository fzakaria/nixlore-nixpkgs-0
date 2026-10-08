From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postsrsd: 2.4.0 -> 2.4.1
Date: Thu, 08 Oct 2026 16:09:33 +0000
Message-ID: <571780.patch.887dc89564cb@nixpkgs.nixlore.dev>
In-Reply-To: <571780@nixpkgs.nixlore.dev>
References: <571780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571780/commits/887dc89564cbeff45398bdbee4ea76246b20f276
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/roehling/postsrsd/blob/2.4.1/CHANGELOG.rst
---
 pkgs/by-name/po/postsrsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postsrsd/package.nix b/pkgs/by-name/po/postsrsd/package.nix
index e204be9dc835..e740efb8144f 100644
--- a/pkgs/by-name/po/postsrsd/package.nix
+++ b/pkgs/by-name/po/postsrsd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "postsrsd";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "roehling";
     repo = "postsrsd";
     tag = finalAttrs.version;
-    hash = "sha256-qDEiow4ymmh6z3/bvSrQXPDv3aOZ/DThMNz4ym7Twk8=";
+    hash = "sha256-wSBTV79lJ4VDUKCGIG1uJm/P3QlviL6zESvo72EA/mw=";
   };
 
   cmakeFlags = [
