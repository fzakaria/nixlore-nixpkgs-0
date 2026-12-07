From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: 2.7.8 -> 2.7.9
Date: Mon, 07 Dec 2026 21:15:54 +0000
Message-ID: <598933.patch.8c8b391468c5@nixpkgs.nixlore.dev>
In-Reply-To: <598933@nixpkgs.nixlore.dev>
References: <598933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598933/commits/8c8b391468c5938302f3ab38af8150144ba03f08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tandoor-recipes/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tandoor-recipes/common.nix b/pkgs/by-name/ta/tandoor-recipes/common.nix
index 8c79ee801adf..741098c07557 100644
--- a/pkgs/by-name/ta/tandoor-recipes/common.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/common.nix
@@ -1,12 +1,12 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "2.7.8";
+  version = "2.7.9";
 
   src = fetchFromGitHub {
     owner = "TandoorRecipes";
     repo = "recipes";
     tag = version;
-    hash = "sha256-054e5dVFgW0U3AqraOVr/ytjbK/41WnJlNG5PnQpBHI=";
+    hash = "sha256-rRfqhSXCYUU3KlBlAYtAtbibGe/nqm4Oe2v12m9xn44=";
   };
 
   yarnHash = "sha256-Y3eCaVusnVIK6zLY59HNq3k7V0NE6hUuS7gMGBGGpe8=";
