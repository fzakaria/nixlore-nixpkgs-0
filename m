From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klog-time-tracker: 7.0 -> 7.1
Date: Fri, 27 Mar 2026 14:58:19 +0000
Message-ID: <504124.patch.d01cca55be40@nixpkgs.nixlore.dev>
In-Reply-To: <504124@nixpkgs.nixlore.dev>
References: <504124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504124/commits/d01cca55be403ce6d926b22e4db22215248cda48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klog-time-tracker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kl/klog-time-tracker/package.nix b/pkgs/by-name/kl/klog-time-tracker/package.nix
index bf3120d8afc0..8767a3169a78 100644
--- a/pkgs/by-name/kl/klog-time-tracker/package.nix
+++ b/pkgs/by-name/kl/klog-time-tracker/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "klog-time-tracker";
-  version = "7.0";
+  version = "7.1";
 
   src = fetchFromGitHub {
     owner = "jotaen";
     repo = "klog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lr9MLEodp+lZSXvRRGnEC74ws3pyxVWxjKgguy3ydZ8=";
+    hash = "sha256-sqHtxaArJ+gStZwZ/bE/luJa7JphbrNgAES0nTKFYTE=";
   };
 
-  vendorHash = "sha256-zaQzDmF9m7pHpOzYxcrQ8loIclM2bWv5W3/9icgvUEY=";
+  vendorHash = "sha256-TyUGsJNWNEMPGg35oXorNFQ1Hjy9u3qRUVYXeabKDAM=";
 
   meta = {
     description = "Command line tool for time tracking in a human-readable, plain-text file format";
