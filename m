From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scip: 0.9.0 -> 0.10.0
Date: Thu, 03 Sep 2026 19:54:57 +0000
Message-ID: <559628.patch.884a57f66561@nixpkgs.nixlore.dev>
In-Reply-To: <559628@nixpkgs.nixlore.dev>
References: <559628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559628/commits/884a57f6656146ad48d30daecfdf38891d01f2c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scip/package.nix b/pkgs/by-name/sc/scip/package.nix
index e9b3605202b7..9adf5673c2af 100644
--- a/pkgs/by-name/sc/scip/package.nix
+++ b/pkgs/by-name/sc/scip/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "scip";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "scip-code";
     repo = "scip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3iUDxZAde1aVpZNFKvuITHg/b+3+sXHQvmjq/f6AIzM=";
+    hash = "sha256-vS4sHyeoigjd5dppdIvpHf03Z0N2f6SNeDfsiMu2Y+g=";
   };
 
-  vendorHash = "sha256-p4/YFp+FY83c0HO+8DBI8qQu4EV0DbXa2rEdfkgfsI4=";
+  vendorHash = "sha256-9oBoNTCPT/7wJbL0Z4S7JSmEqVI2JIeJUCmhpdBr/QI=";
 
   subPackages = [ "cmd/scip" ];
 
