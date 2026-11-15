From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passdetective: 1.0.7 -> 1.1.0
Date: Sun, 15 Nov 2026 21:13:26 +0000
Message-ID: <588751.patch.0d6946e6e4d9@nixpkgs.nixlore.dev>
In-Reply-To: <588751@nixpkgs.nixlore.dev>
References: <588751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588751/commits/0d6946e6e4d9b9ca5e59b8fc6dea6efdc7ab4269
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passdetective/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/passdetective/package.nix b/pkgs/by-name/pa/passdetective/package.nix
index 6d447103ca14..ee9714a0389b 100644
--- a/pkgs/by-name/pa/passdetective/package.nix
+++ b/pkgs/by-name/pa/passdetective/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "passdetective";
-  version = "1.0.7";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "aydinnyunus";
     repo = "PassDetective";
     rev = finalAttrs.version;
-    hash = "sha256-ln+nKESCYNQwTB6njNQBNUGmF+NXqgzmM1sb/d6ZBcU=";
+    hash = "sha256-v+jI6bTCoqwV9VRVPXOwDdG7+eG9oKnbvfeOl2yXMoI=";
   };
 
   vendorHash = "sha256-4FF0aQiuVN382RBCYI7SpoB8U8MZoXTomuFEvcbcREg=";
