From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktn-cli: 0.25.0 -> 0.25.1
Date: Fri, 27 Nov 2026 02:42:30 +0000
Message-ID: <593946.patch.44a1f55ad151@nixpkgs.nixlore.dev>
In-Reply-To: <593946@nixpkgs.nixlore.dev>
References: <593946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593946/commits/44a1f55ad151175a2b4806bf880b94b3f3e00696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdktn-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cd/cdktn-cli/package.nix b/pkgs/by-name/cd/cdktn-cli/package.nix
index b01d03d57129..5202218ce3b6 100644
--- a/pkgs/by-name/cd/cdktn-cli/package.nix
+++ b/pkgs/by-name/cd/cdktn-cli/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdktn-cli";
-  version = "0.25.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "open-constructs";
     repo = "cdk-terrain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TgLhIiv6v4jH8afqX907sOtejXD0TH1InOThNPCum1o=";
+    hash = "sha256-fozb1vf7lDc4pRwbdgy3o4wBTo9CwA/mBmyG+qHy2iA=";
   };
 
   pnpmWorkspaces = [ "cdktn-cli..." ];
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     fetcherVersion = 3;
-    hash = "sha256-zo5zwdxRXKbFSeiOBBekie/ky1qyAk9UugPWB5j5S40=";
+    hash = "sha256-DJ7AyiPPvkRM8z+BBXllon0RdunED77HElg1/bVAC9g=";
     pnpm = pnpm_10;
   };
 
