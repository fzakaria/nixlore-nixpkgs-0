From: "ioitiki" <andymalkin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flyctl: update vendorHash for 0.4.7
Date: Fri, 06 Feb 2026 20:18:51 +0000
Message-ID: <487741.patch.fc948be39236@nixpkgs.nixlore.dev>
In-Reply-To: <487741@nixpkgs.nixlore.dev>
References: <487741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487741/commits/fc948be39236f80aa181839f5e42f87855a563c9
X-GitHub-Login: ioitiki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 2316b8a8718a..f1c86826040f 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -22,7 +22,7 @@ buildGoModule rec {
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-0uInt5zqjN0EbqxBlnLpJBhpky6uQJsohrYaDwJ/Bps=";
+  vendorHash = "sha256-ZFndKiNdmRxgxwl2UevKdLKbOjG1BH0iDbt/+qut4qM=";
 
   subPackages = [ "." ];
 
