From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype-cli: 0.4.0 -> 0.5.0
Date: Sun, 18 Oct 2026 22:46:12 +0000
Message-ID: <575774.patch.c2e70f313410@nixpkgs.nixlore.dev>
In-Reply-To: <575774@nixpkgs.nixlore.dev>
References: <575774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575774/commits/c2e70f31341053bfea063f5cb9c7447d71c05272
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
index 2008d77a38e8..fc653a0751e5 100644
--- a/pkgs/by-name/an/anytype-cli/package.nix
+++ b/pkgs/by-name/an/anytype-cli/package.nix
@@ -10,16 +10,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "anytype-cli";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "anytype-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RDWCFPvQISjpjLnmwJMvzfDODGQEEJW/Mt2cpDnx1ns=";
+    hash = "sha256-xLR2drI0THlwknb6AWgZj81zGmGQrtaVYPxEtsJ3SIA=";
   };
 
-  vendorHash = "sha256-nEJ/EwagspWVCr13oTwOSdxdeb0Or+tcwNs2bJV/OjM=";
+  vendorHash = "sha256-4MkXsSCa4c6aXLJ/tZ5w0tE3BnGkTak4lprrozs61oI=";
   proxyVendor = true;
 
   env.CGO_ENABLED = 1;
