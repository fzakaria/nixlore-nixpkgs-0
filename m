From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godef: 1.1.2 -> 1.2.0
Date: Thu, 27 Aug 2026 00:46:28 +0000
Message-ID: <556872.patch.0d8a3d717a3b@nixpkgs.nixlore.dev>
In-Reply-To: <556872@nixpkgs.nixlore.dev>
References: <556872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556872/commits/0d8a3d717a3b94a0288deb4e9cc4d4777b1a9c69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godef/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/godef/package.nix b/pkgs/by-name/go/godef/package.nix
index deb60e509ac3..590922ade311 100644
--- a/pkgs/by-name/go/godef/package.nix
+++ b/pkgs/by-name/go/godef/package.nix
@@ -6,12 +6,12 @@
 
 buildGoModule rec {
   pname = "godef";
-  version = "1.1.2";
+  version = "1.2.0";
   rev = "v${version}";
 
   subPackages = [ "." ];
 
-  vendorHash = null;
+  vendorHash = "sha256-WjOPmkzOZC0cXOJKAU6iU/Y+NzBv6fHB8xwNMKDnhvY=";
 
   doCheck = false;
 
@@ -19,7 +19,7 @@ buildGoModule rec {
     inherit rev;
     owner = "rogpeppe";
     repo = "godef";
-    sha256 = "0rhhg73kzai6qzhw31yxw3nhpsijn849qai2v9am955svmnckvf4";
+    sha256 = "sha256-0qmKn0TIrRH3B54/7/XB1zjaVA4R3LbbsPzLByfEJuo=";
   };
 
   meta = {
