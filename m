From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharefinder: 1.4.0 -> 1.5.2
Date: Fri, 04 Dec 2026 20:54:14 +0000
Message-ID: <597649.patch.16236222e60d@nixpkgs.nixlore.dev>
In-Reply-To: <597649@nixpkgs.nixlore.dev>
References: <597649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597649/commits/16236222e60d7fd9cd159b3350e2e5987ba3e552
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sharefinder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/sharefinder/package.nix b/pkgs/by-name/sh/sharefinder/package.nix
index a8246a941093..53a12f3682cd 100644
--- a/pkgs/by-name/sh/sharefinder/package.nix
+++ b/pkgs/by-name/sh/sharefinder/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "sharefinder";
-  version = "1.4.0";
+  version = "1.5.2";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "vflame6";
     repo = "sharefinder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-82hQPz05Xzvq5ggUht3GFaJ+3yEjES94mfZjQd5a+rA=";
+    hash = "sha256-ReXreetcS8p58S+wOau+YNu1sCCDplTdBQdHGp7qhXM=";
   };
 
-  vendorHash = "sha256-ABPq6WKYIjyCX5K8iU++6dszUW7s9Ld1Queb2hGdGzs=";
+  vendorHash = "sha256-iyNZzAJGH8Nc3oUuIzQuZVOFbanAz05C9IRs8zobJl4=";
 
   ldflags = [
     "-s"
