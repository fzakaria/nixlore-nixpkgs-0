From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] korrect: 0.3.5 -> 0.3.6
Date: Fri, 20 Feb 2026 08:43:39 +0000
Message-ID: <492409.patch.4a66906b5497@nixpkgs.nixlore.dev>
In-Reply-To: <492409@nixpkgs.nixlore.dev>
References: <492409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492409/commits/4a66906b54971bd925293930c9f5b9d0ff233212
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/korrect/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/korrect/package.nix b/pkgs/by-name/ko/korrect/package.nix
index 5f6a34c8aed5..01842057b6a2 100644
--- a/pkgs/by-name/ko/korrect/package.nix
+++ b/pkgs/by-name/ko/korrect/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "korrect";
-  version = "0.3.5";
+  version = "0.3.6";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-2NzfMCMIIZM9/Z7MM8cenqtNCZsbivrjhBFlBQSgV8s=";
+    hash = "sha256-w+XO3KMzXAssleH/Zs8dpZxG7w4hQRsoxMQLORjv1fA=";
   };
-  cargoHash = "sha256-Xjbc/QpcL6U8z+YwK5UjLRkHThqTIccjQc86nlOMEqE=";
+  cargoHash = "sha256-uLRFXzTyoZw9H4qEkH6/B+/zE+YQc9yp5LIJRheB5/k=";
 
   # Tests create a local http server to check the download functionality
   __darwinAllowLocalNetworking = true;
