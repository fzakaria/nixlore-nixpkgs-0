From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkbrr: 1.28.0 -> 1.30.0
Date: Sun, 06 Dec 2026 13:36:59 +0000
Message-ID: <598310.patch.9ee30695bdb0@nixpkgs.nixlore.dev>
In-Reply-To: <598310@nixpkgs.nixlore.dev>
References: <598310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598310/commits/9ee30695bdb08bdd578b1934baa54910db5ca00b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkbrr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mkbrr/package.nix b/pkgs/by-name/mk/mkbrr/package.nix
index 3a4b951faff8..ea7b9497bfa8 100644
--- a/pkgs/by-name/mk/mkbrr/package.nix
+++ b/pkgs/by-name/mk/mkbrr/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mkbrr";
-  version = "1.28.0";
+  version = "1.30.0";
 
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "mkbrr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6T7/HrCXMVun1Q+ZlBSGbV/ct88BVuf/I4KzdER5XGg=";
+    hash = "sha256-aeemF33lYwcotcqqeR1mv1VWW41NVLm2l8S3/5mVh7M=";
   };
 
   vendorHash = "sha256-xvDgEN3FeSDmKtO66+8MLVW0cL9zHijk6XugeWGJxCA=";
