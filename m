From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolt: 2.7.6 -> 2.7.8
Date: Wed, 02 Dec 2026 09:31:08 +0000
Message-ID: <596520.patch.efebe14d2fa6@nixpkgs.nixlore.dev>
In-Reply-To: <596520@nixpkgs.nixlore.dev>
References: <596520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596520/commits/efebe14d2fa62eee7d7fb6df277dc27cc96de26d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dolt/package.nix b/pkgs/by-name/do/dolt/package.nix
index 15de59c47008..a920c1910ef5 100644
--- a/pkgs/by-name/do/dolt/package.nix
+++ b/pkgs/by-name/do/dolt/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "dolt";
-  version = "2.7.6";
+  version = "2.7.8";
 
   src = fetchFromGitHub {
     owner = "dolthub";
     repo = "dolt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ymy7VxaHyMSaYfBlHKhw6OP0OVdqTsYqUM5l3L5wrFk=";
+    hash = "sha256-K/qutUTbCidXS3JyZnBvMq63uQ/vTHcyBYag050BBI8=";
   };
 
   modRoot = "./go";
   subPackages = [ "cmd/dolt" ];
-  vendorHash = "sha256-dDA5JlmaXqgpXkOzhCUGVKvnRWA1eA+qH086GrRb7fM=";
+  vendorHash = "sha256-GAdbOZ8MWr6sCrT1qQtE4/dR2tM1+Snes8Tag32hrMI=";
   proxyVendor = true;
   doCheck = false;
 
