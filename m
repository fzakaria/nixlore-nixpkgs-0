From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: 2.20.2 -> 2.20.3
Date: Thu, 03 Dec 2026 04:32:00 +0000
Message-ID: <596910.patch.24598d1a14ba@nixpkgs.nixlore.dev>
In-Reply-To: <596910@nixpkgs.nixlore.dev>
References: <596910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596910/commits/24598d1a14bae66ed5a2da8afead2c9e2d1649d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index cc9bd246b16d..e0c68b5b32cf 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -11,7 +11,7 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "goreleaser";
-  version = "2.20.2";
+  version = "2.20.3";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGo127Module (finalAttrs: {
     owner = "goreleaser";
     repo = "goreleaser";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GDN753/Lx8yNWw1pLIge7UNbxh1ZQLt0/qj3m0actrQ=";
+    hash = "sha256-IWe/MJ1msbb9E2N2afHGif9B1FS5eH6GfWeJ4RRVtEQ=";
   };
 
-  vendorHash = "sha256-dWjLZnXj/vGs+tcx2MUyHKA5TEZgo5NCZSeUzmQh1sU=";
+  vendorHash = "sha256-oaPXv/GEJqnAza6+wZAXwQ02Qh/LhkzEAA7Bj9BRhig=";
 
   ldflags = [
     "-s"
