From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schedctl: 1.2.1 -> 1.3.0
Date: Wed, 05 Aug 2026 06:23:15 +0000
Message-ID: <549405.patch.bb4bc1e85c20@nixpkgs.nixlore.dev>
In-Reply-To: <549405@nixpkgs.nixlore.dev>
References: <549405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549405/commits/bb4bc1e85c20e5a2c5548d978bafffd37aad9d82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schedctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/schedctl/package.nix b/pkgs/by-name/sc/schedctl/package.nix
index fb4587bc6d36..023af336ac00 100644
--- a/pkgs/by-name/sc/schedctl/package.nix
+++ b/pkgs/by-name/sc/schedctl/package.nix
@@ -10,17 +10,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "schedctl";
-  version = "1.2.1";
+  version = "1.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "schedkit";
     repo = "schedctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5LxD4420WCdHWcz7Yb0JV+ar4gSf/xsbkeHLPdLV1eY=";
+    hash = "sha256-59m9hJjB2f6s+a4IgjppXRLpwXKEuXimiCl2Av6WXJ4=";
   };
 
-  vendorHash = "sha256-LMYJlvUmGejHk/AA/k2WwoI2Gtw3rNYgsklUcK+cB40=";
+  vendorHash = "sha256-ZjHa6frReZHnmnszEwO9SdGlWph1Fo5GxWC3UMCbs0Q=";
   proxyVendor = true;
 
   subPackages = [ "." ];
