From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glci: 0.7.0 -> 0.8.0
Date: Wed, 02 Dec 2026 12:44:20 +0000
Message-ID: <596587.patch.a0927f5782e3@nixpkgs.nixlore.dev>
In-Reply-To: <596587@nixpkgs.nixlore.dev>
References: <596587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596587/commits/a0927f5782e30bec65c2eda4b80aa8357b53efe3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glci/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
index 1a547f9afa33..2fe04c1a5b1d 100644
--- a/pkgs/by-name/gl/glci/package.nix
+++ b/pkgs/by-name/gl/glci/package.nix
@@ -13,7 +13,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "glci";
-  version = "0.7.0";
+  version = "0.8.0";
 
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     owner = "runner-tools";
     repo = "glci";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S6MvJIAQmRqrME+sl/2MUiQ2FsStbcn6lclxRY8s+X4=";
+    hash = "sha256-vlz75vm09jrtcMMobx51Lnj7sTtObBqHyeLCaBPoR9g=";
   };
 
   vendorHash = "sha256-XOpUoZGQy6eZxHIfi52Bfpwg5GKj0DUSPDG+vx02Hs4=";
