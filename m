From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkbrr: 1.27.0 -> 1.28.0
Date: Thu, 26 Nov 2026 12:07:41 +0000
Message-ID: <593590.patch.6fe699d08b97@nixpkgs.nixlore.dev>
In-Reply-To: <593590@nixpkgs.nixlore.dev>
References: <593590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593590/commits/6fe699d08b971e9449096e80f1278b8d1d4bfc2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkbrr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mk/mkbrr/package.nix b/pkgs/by-name/mk/mkbrr/package.nix
index b1dad64916be..3a4b951faff8 100644
--- a/pkgs/by-name/mk/mkbrr/package.nix
+++ b/pkgs/by-name/mk/mkbrr/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mkbrr";
-  version = "1.27.0";
+  version = "1.28.0";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "mkbrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dK33AjsurzL80sqpvcZQd0cWZXRn2A3UjESp2DeI0lI=";
+    hash = "sha256-6T7/HrCXMVun1Q+ZlBSGbV/ct88BVuf/I4KzdER5XGg=";
   };
 
-  vendorHash = "sha256-dkj9Gpg8TDVNXRTHhvXSCkTJf6NkfHeKkqEQmyzcMLk=";
+  vendorHash = "sha256-xvDgEN3FeSDmKtO66+8MLVW0cL9zHijk6XugeWGJxCA=";
 
   # From v1.23.0, a separate Go module (GUI) was introduced into the repo. Build only the cli tool.
   subPackages = [ "." ];
