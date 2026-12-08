From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-aw: 1.2.2 -> 1.4.8
Date: Tue, 08 Dec 2026 00:40:46 +0000
Message-ID: <599034.patch.7554559d99fc@nixpkgs.nixlore.dev>
In-Reply-To: <599034@nixpkgs.nixlore.dev>
References: <599034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599034/commits/7554559d99fcca8494e945753f4fc32dd3f123f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-aw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-aw/package.nix b/pkgs/by-name/gh/gh-aw/package.nix
index a5a048df1217..5675c6c8c016 100644
--- a/pkgs/by-name/gh/gh-aw/package.nix
+++ b/pkgs/by-name/gh/gh-aw/package.nix
@@ -6,7 +6,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gh-aw";
-  version = "1.2.2";
+  version = "1.4.8";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ buildGoModule (finalAttrs: {
     owner = "github";
     repo = "gh-aw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-juQLEjflVZch3iq/1rBz9tf7ecTdhlLgSxMXNsirXmw=";
+    hash = "sha256-XVKtIBs3drmyCHDye9Q6Mq9CdL00apTkZfmwgvxpAr0=";
   };
 
-  vendorHash = "sha256-cjz7FLnBdWN9iwF/qGS0t1LZKTZyTYfCY/ggKqpySCo=";
+  vendorHash = "sha256-e6iIBxMIxvQd4oil6pPBAF0ppjJlchC88FuY1c12WAc=";
 
   subPackages = [ "cmd/gh-aw" ];
 
