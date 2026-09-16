From: "Holiu618" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipe: 2.4.6 -> 2.4.7
Date: Wed, 16 Sep 2026 14:25:40 +0000
Message-ID: <563924.patch.f53901a800e2@nixpkgs.nixlore.dev>
In-Reply-To: <563924@nixpkgs.nixlore.dev>
References: <563924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563924/commits/f53901a800e27ea6ae1a8e39ff1417228c7eea30
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/turbot/steampipe/compare/v2.4.6...v2.4.7

Changelog: https://github.com/turbot/steampipe/blob/v2.4.7/CHANGELOG.md
---
 pkgs/by-name/st/steampipe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steampipe/package.nix b/pkgs/by-name/st/steampipe/package.nix
index 79ea2b583cad..0be4c83aed3c 100644
--- a/pkgs/by-name/st/steampipe/package.nix
+++ b/pkgs/by-name/st/steampipe/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "steampipe";
-  version = "2.4.6";
+  version = "2.4.7";
 
   env.CGO_ENABLED = 0;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "turbot";
     repo = "steampipe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gZHfSuI5vqojl/OMKIwn8MYVKaUs5qzzRsle50D3wrA=";
+    hash = "sha256-+r/RMbFrja0gis2OnmRw7zW3MCUmVnrCyPNgPqcBrJo=";
   };
 
-  vendorHash = "sha256-peqcrkRX6QlXnFl2V+e//ROmpT8HOtRbvzJM9zZUaT8=";
+  vendorHash = "sha256-DZ1lriT05HFet1tSNzJjRzuxM090XRqLCDByUIpnMfg=";
   proxyVendor = true;
 
   postPatch = ''
