From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.131.0 -> 1.133.0
Date: Thu, 26 Nov 2026 09:20:54 +0000
Message-ID: <593512.patch.e20f02e6f29d@nixpkgs.nixlore.dev>
In-Reply-To: <593512@nixpkgs.nixlore.dev>
References: <593512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593512/commits/e20f02e6f29ddffd336a3d2d4e0a9e11a30bb6a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index d55b5ac395e2..7d0b6426f29f 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.131.0";
+  version = "1.133.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zfgd3OqU4EPJr0Cy/0ZY1OmHSqukBN1ZFZ11U9BnsOk=";
+    hash = "sha256-qrGJKxHRgN1/nHKfn0Sr7bMOeBc6T4PJfCfn7iBDbSg=";
   };
 
-  vendorHash = "sha256-jNtobjqz1sa8wTckyt9OMNKI0QOwotM8TR9wxrkA/Ag=";
+  vendorHash = "sha256-GYRTtX79Cah1i7pa7JuFgMeOLkls1w8d9bzjvxC3a3s=";
 
   ldflags = [
     "-s"
