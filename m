From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.4.123 -> 0.5.5
Date: Mon, 09 Nov 2026 17:01:53 +0000
Message-ID: <585581.patch.2c3b36ac5522@nixpkgs.nixlore.dev>
In-Reply-To: <585581@nixpkgs.nixlore.dev>
References: <585581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585581/commits/2c3b36ac5522df3a0edbb4e83bb014205dc618a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index fe01e869dc2e..2c650d0306b4 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.4.123";
+  version = "0.5.5";
 
   src = fetchFromGitHub {
     owner = "superfly";
@@ -22,11 +22,11 @@ buildGoModule rec {
       cd "$out"
       git rev-parse HEAD > COMMIT
     '';
-    hash = "sha256-CQgcwXqjBmuZ5pS9jAZ0lR8c1DpUNF4UV+fSCSySwCc=";
+    hash = "sha256-8s34PK0GgaxuYpC42XFhjerH5DCxl1ncnwzDUAPGjco=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-3e9O/KDqNfBz017fl8vJ1+hRBV4ClK8boYouEZax1RY=";
+  vendorHash = "sha256-uX2Nas7YHa+toWuCdW72XHMF41oSdrIYLm9+OP3Y+s8=";
 
   subPackages = [ "." ];
 
