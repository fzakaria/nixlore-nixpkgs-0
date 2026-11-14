From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.128.0 -> 1.130.0
Date: Sat, 14 Nov 2026 10:46:35 +0000
Message-ID: <588069.patch.3e569d2f269a@nixpkgs.nixlore.dev>
In-Reply-To: <588069@nixpkgs.nixlore.dev>
References: <588069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588069/commits/3e569d2f269a069681999ecb4a72e9b7140cc24e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index ef35ee9ce3b5..09e95ebb1d8e 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.128.0";
+  version = "1.130.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Uihcx/2y+FMp30JikEWd91/AL6RxUBeZjuCmtUlMP4g=";
+    hash = "sha256-9miIOYrUvUfvB6//j/gV19Sn85CCBkSAcY/cZ5sXO0I=";
   };
 
-  vendorHash = "sha256-wlDtdRd/op7aLQszGrw7DTHDAGjXVOgpupGHu6MRn7M=";
+  vendorHash = "sha256-4Ate/Cm5gLoEjm9nEm6I7GHfQZjygalbhPiOrxYpDf8=";
 
   ldflags = [
     "-s"
