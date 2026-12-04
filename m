From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runpodctl: 3.1.1 -> 3.1.2
Date: Fri, 04 Dec 2026 19:21:43 +0000
Message-ID: <597617.patch.d59f5c8e679f@nixpkgs.nixlore.dev>
In-Reply-To: <597617@nixpkgs.nixlore.dev>
References: <597617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597617/commits/d59f5c8e679f006ad62e2cb3d023fd53ee4b47a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runpodctl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runpodctl/package.nix b/pkgs/by-name/ru/runpodctl/package.nix
index 59e43f48e251..8820b0006925 100644
--- a/pkgs/by-name/ru/runpodctl/package.nix
+++ b/pkgs/by-name/ru/runpodctl/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "runpodctl";
-  version = "3.1.1";
+  version = "3.1.2";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "runpod";
     repo = "runpodctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-09EOqntCGEuOKiWceiT1gfAQ4du0zMoFg20KrmQLgZ4=";
+    hash = "sha256-fcr3211JljkGWJ7dJTnScdyy3hWsk2Ob7gcgDDXqXXI=";
   };
 
   vendorHash = "sha256-M7eyEoE9FAGZvHvIwrvVYyDCcyYxnn7bWBTOBDRl7aU=";
