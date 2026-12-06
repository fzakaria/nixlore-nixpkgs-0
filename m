From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.133.0 -> 1.135.0
Date: Sun, 06 Dec 2026 09:42:10 +0000
Message-ID: <598262.patch.12b7e693f3d4@nixpkgs.nixlore.dev>
In-Reply-To: <598262@nixpkgs.nixlore.dev>
References: <598262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598262/commits/12b7e693f3d402d41138d0b08aaa525a71948120
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 7d0b6426f29f..2105e8ea3086 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.133.0";
+  version = "1.135.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qrGJKxHRgN1/nHKfn0Sr7bMOeBc6T4PJfCfn7iBDbSg=";
+    hash = "sha256-rXIR2viEFniE7baiu66Dv+snR+E15P+K7LQxBdL1bIo=";
   };
 
-  vendorHash = "sha256-GYRTtX79Cah1i7pa7JuFgMeOLkls1w8d9bzjvxC3a3s=";
+  vendorHash = "sha256-67uotOhkwwO/NwYuvQFB+CsMXrtZsB10Lb5JTxvsVPM=";
 
   ldflags = [
     "-s"
