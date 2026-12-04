From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adrs: 0.13.0 -> 0.13.1
Date: Fri, 04 Dec 2026 07:16:24 +0000
Message-ID: <597373.patch.ab6616593cb7@nixpkgs.nixlore.dev>
In-Reply-To: <597373@nixpkgs.nixlore.dev>
References: <597373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597373/commits/ab6616593cb79667e1b59614b7e909f375b1ec66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adrs/package.nix b/pkgs/by-name/ad/adrs/package.nix
index fd62b50a7da8..457469f9fc90 100644
--- a/pkgs/by-name/ad/adrs/package.nix
+++ b/pkgs/by-name/ad/adrs/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "adrs";
-  version = "0.13.0";
+  version = "0.13.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "joshrotenberg";
     repo = "adrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XBSGK63MEpCy2jNqn2XPUmKXgmmRAYFKPupoRvG5R+8=";
+    hash = "sha256-KmmDFCuWH0lqsy6NauTUMU7V68eplkAGGrH8k2TxYgg=";
   };
 
-  cargoHash = "sha256-sdkUYSC2OmVIL8b3u6q0Lv9yWRiijTzI7l7ch3tszsc=";
+  cargoHash = "sha256-JeIA5ACi7i2E2JX8DuskhGax5jTd57rYH8pZ5UekVgc=";
 
   nativeBuildInputs = [ pkg-config ];
 
