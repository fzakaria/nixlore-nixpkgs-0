From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vnstat: 2.13 -> 2.14
Date: Sat, 31 Oct 2026 20:40:27 +0000
Message-ID: <581528.patch.42254322548a@nixpkgs.nixlore.dev>
In-Reply-To: <581528@nixpkgs.nixlore.dev>
References: <581528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581528/commits/42254322548a00c6dec3088cf7d25d69be6c03f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vn/vnstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vn/vnstat/package.nix b/pkgs/by-name/vn/vnstat/package.nix
index 136d6c43b4be..bc4573c1b495 100644
--- a/pkgs/by-name/vn/vnstat/package.nix
+++ b/pkgs/by-name/vn/vnstat/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vnstat";
-  version = "2.13";
+  version = "2.14";
 
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vergoh";
     repo = "vnstat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xd3s4Wrtfwis0dxRijeWhfloHcXPUNAj0P91uWi1C3M=";
+    hash = "sha256-HHu3s+dfNpdMgJpX2afTSfamNVNOyL+jJgdLXkfC5cQ=";
   };
 
   strictDeps = true;
