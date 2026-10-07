From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certstrap: 1.3.0 -> 1.4.0
Date: Wed, 07 Oct 2026 06:45:56 +0000
Message-ID: <571195.patch.e5e6d7a70240@nixpkgs.nixlore.dev>
In-Reply-To: <571195@nixpkgs.nixlore.dev>
References: <571195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571195/commits/e5e6d7a70240d9971de661586376b30704e1ccbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certstrap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/certstrap/package.nix b/pkgs/by-name/ce/certstrap/package.nix
index 26be9c5e6151..8e7442b265c0 100644
--- a/pkgs/by-name/ce/certstrap/package.nix
+++ b/pkgs/by-name/ce/certstrap/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "certstrap";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "square";
     repo = "certstrap";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-mbZtomR8nnawXr3nGVSEuVObe79M1CqTlYN/aEpKmcU=";
+    sha256 = "sha256-/KdlGm3rpvvJpQcwR2GiJkkdd0Pb7BP8VyKPtIRjh7M=";
   };
 
-  vendorHash = "sha256-r7iYhTmFKTjfv11fEerC72M7JBp64rWfbkoTKzObNqM=";
+  vendorHash = "sha256-Xdq+Lp7IpwrbaPwlni1KT2KDKb9nsHIYSWJ/nDyqm94=";
 
   subPackages = [ "." ];
 
