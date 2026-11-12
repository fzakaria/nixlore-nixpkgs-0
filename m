From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraform-docs: 0.24.0 -> 0.25.1
Date: Thu, 12 Nov 2026 15:48:42 +0000
Message-ID: <587247.patch.8c9f55ab35cf@nixpkgs.nixlore.dev>
In-Reply-To: <587247@nixpkgs.nixlore.dev>
References: <587247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587247/commits/8c9f55ab35cf5568109620687af8265dca421e5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-docs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform-docs/package.nix b/pkgs/by-name/te/terraform-docs/package.nix
index 38de53744df6..a2e1653986d1 100644
--- a/pkgs/by-name/te/terraform-docs/package.nix
+++ b/pkgs/by-name/te/terraform-docs/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "terraform-docs";
-  version = "0.24.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "terraform-docs";
     repo = "terraform-docs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9bTri27VyZgpCsgKoClQh9PCHK5WkARdp1DphlGKxeA=";
+    hash = "sha256-SN93J74qeNwARrZ5CPRxWgsybOjo22KG/7afsg7Qqj4=";
   };
 
-  vendorHash = "sha256-k4xypyNk80EXH823oItjc45kkupjTSXHybnMrKEgFvs=";
+  vendorHash = "sha256-LpkgDSPiKaIO7RowuizfvHOSzVSbwrE/fr1CTurgR6E=";
 
   ldflags = [
     "-s"
