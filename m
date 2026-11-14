From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsoff: 0.1.5 -> 0.1.6
Date: Sat, 14 Nov 2026 05:23:13 +0000
Message-ID: <587970.patch.daa1eba70fe6@nixpkgs.nixlore.dev>
In-Reply-To: <587970@nixpkgs.nixlore.dev>
References: <587970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587970/commits/daa1eba70fe603591cbdfeeeaffd8595de230589
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsoff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ls/lsoff/package.nix b/pkgs/by-name/ls/lsoff/package.nix
index d3998e44ac34..e6ac18b1d525 100644
--- a/pkgs/by-name/ls/lsoff/package.nix
+++ b/pkgs/by-name/ls/lsoff/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lsoff";
-  version = "0.1.5";
+  version = "0.1.6";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "yutat23";
     repo = "lsoff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YG8p0GcGSc1DprohvAE8iR+k1lExGTl6IXc5bOJThQE=";
+    hash = "sha256-yR3/5wLApZdw8/0JSf49630mMRrLA8AF5YXojxACTaY=";
   };
 
   vendorHash = "sha256-IQJQwWWL7fRbfA+u92yv7oV5LYuhu8BW4DGTlHHwXs4=";
