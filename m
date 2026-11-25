From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvetui: 1.4.4 -> 1.4.5
Date: Wed, 25 Nov 2026 06:33:53 +0000
Message-ID: <592857.patch.d60cb2f3404d@nixpkgs.nixlore.dev>
In-Reply-To: <592857@nixpkgs.nixlore.dev>
References: <592857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592857/commits/d60cb2f3404dc64abb71891e3e56836800ea268a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvetui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pv/pvetui/package.nix b/pkgs/by-name/pv/pvetui/package.nix
index e6ae5ba8b99f..3537e0ad6f33 100644
--- a/pkgs/by-name/pv/pvetui/package.nix
+++ b/pkgs/by-name/pv/pvetui/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "pvetui";
-  version = "1.4.4";
+  version = "1.4.5";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ buildGoModule (finalAttrs: {
     owner = "devnullvoid";
     repo = "pvetui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v17/26uqZ5481qYxJpljehse0mUq1uTS3Vdm+NFnONI=";
+    hash = "sha256-A+1sDdO5Z/DqE1Vsvk4If4e6oOeHDV9HJqDO4Ko/aWc=";
   };
 
-  vendorHash = "sha256-WJhQVt+UZj5N+P6spH9soS2UMnaWt2/rj1juiMF6fWU=";
+  vendorHash = "sha256-+gsHBGvn75fXwzphLKcu4DSgYppaPQiEZVAVFA21teU=";
 
   subPackages = [ "cmd/pvetui" ];
 
