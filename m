From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewaita: 1.0.5 -> 1.0.8
Date: Thu, 25 Sep 2025 12:14:19 +0000
Message-ID: <446021.patch.89c2d61f0fcc@nixpkgs.nixlore.dev>
In-Reply-To: <446021@nixpkgs.nixlore.dev>
References: <446021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446021/commits/89c2d61f0fcc3e1908cfd38fda7d2b0891c3d430
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewaita/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index f3089ef6b39d..e90782854d23 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -16,7 +16,7 @@
   nix-update-script,
 }:
 let
-  version = "1.0.5";
+  version = "1.0.8";
 in
 python3Packages.buildPythonApplication {
   pname = "rewaita";
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication {
     owner = "SwordPuffin";
     repo = "Rewaita";
     tag = "v${version}";
-    hash = "sha256-Q4HUly78liI0OfmD9llR+00qUKE+mioeNE0TIypCB9k=";
+    hash = "sha256-T1MrSg3DO6U/ztX4LYB1Uhpne+7xAfr8+INV5CyS0eE=";
   };
 
   postPatch = ''
