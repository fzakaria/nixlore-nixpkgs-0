From: "uncenter" <uncenter@uncenter.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tree-sitter: remove upstreamed patch for `-` in grammar names
Date: Sun, 22 Nov 2026 03:05:45 +0000
Message-ID: <591571.patch.e5012e24ec68@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571/commits/e5012e24ec683910bc3d001d2bccbb3d0ea10f87
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch should have been included upstream since v27.0.0.
---
 pkgs/by-name/tr/tree-sitter/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 5a157465761c..143dadffa158 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -206,11 +206,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (substitute {
       src = ./remove-web-interface.patch;
     })
-    (fetchpatch {
-      name = "feat: allow `-` in grammar names";
-      url = "https://github.com/tree-sitter/tree-sitter/commit/7d3c32125379c1dc02f47277bcd4eceaac299bdb.diff";
-      hash = "sha256-ZNjdNateHVHDy0/txlAW8TUdz+DVxLKXpw8ojZbIQS8=";
-    })
   ];
 
   postPatch =
