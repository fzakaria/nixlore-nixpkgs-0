From: "Roman" <roman@lerchster.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] proton-cli: 1.5.0 -> 1.7.0
Date: Wed, 06 May 2026 21:01:00 +0000
Message-ID: <517435.patch.c5861e2c3d4b@nixpkgs.nixlore.dev>
In-Reply-To: <517435@nixpkgs.nixlore.dev>
References: <517435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517435/commits/c5861e2c3d4b45ce4227d09cf57f6ed1e91a08f3
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cli/package.nix b/pkgs/by-name/pr/proton-cli/package.nix
index 85117bcc12b2..149950dda33a 100644
--- a/pkgs/by-name/pr/proton-cli/package.nix
+++ b/pkgs/by-name/pr/proton-cli/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "proton-cli";
-  version = "1.5.0";
+  version = "1.7.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "roman-16";
     repo = "proton-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RJBC5oxTv27SrEfBd5DqlR3FcD56BkIf+046Jwfctzo=";
+    hash = "sha256-cUAHeNzJu9hZRSrLdJXk3LbA8Wo/CR0kfqQSKxMBdXA=";
   };
 
-  vendorHash = "sha256-SlvrTjL8CMWSvoIU4rp4hP4dtDVGH7HAs3xyycfrKQA=";
+  vendorHash = "sha256-75zPvpyGHgmQRhWdkQWdWafkMgpWvLKwAoaRXDwmO3k=";
 
   subPackages = [ "." ];
 
