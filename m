From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipe: 2.4.7 -> 2.4.9
Date: Mon, 26 Oct 2026 05:10:06 +0000
Message-ID: <579087.patch.3319e46f1c7d@nixpkgs.nixlore.dev>
In-Reply-To: <579087@nixpkgs.nixlore.dev>
References: <579087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579087/commits/3319e46f1c7d4e2a597f05ec8e4e61227c8fd96f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steampipe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steampipe/package.nix b/pkgs/by-name/st/steampipe/package.nix
index 0be4c83aed3c..0cffbe1bc03c 100644
--- a/pkgs/by-name/st/steampipe/package.nix
+++ b/pkgs/by-name/st/steampipe/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "steampipe";
-  version = "2.4.7";
+  version = "2.4.9";
 
   env.CGO_ENABLED = 0;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "turbot";
     repo = "steampipe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+r/RMbFrja0gis2OnmRw7zW3MCUmVnrCyPNgPqcBrJo=";
+    hash = "sha256-t+qTT5+FOFkuURjUWKZ5JgP1S8ZYAh+pfzdO3V5s42E=";
   };
 
-  vendorHash = "sha256-DZ1lriT05HFet1tSNzJjRzuxM090XRqLCDByUIpnMfg=";
+  vendorHash = "sha256-iCVn+MjHwKl5OOAOi3BM/PdtMjO+k8zbOZZU13SzArs=";
   proxyVendor = true;
 
   postPatch = ''
