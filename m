From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matcha: 1.5.0 -> 1.7.0
Date: Sun, 06 Dec 2026 22:27:35 +0000
Message-ID: <598489.patch.43e85bac7921@nixpkgs.nixlore.dev>
In-Reply-To: <598489@nixpkgs.nixlore.dev>
References: <598489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598489/commits/43e85bac79217326abfff0a9c3cfc11788c2a184
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
index e49e145fffe0..888cf55a315c 100644
--- a/pkgs/by-name/ma/matcha/package.nix
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -14,13 +14,13 @@ buildGoLatestModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "matcha";
-  version = "1.5.0";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "floatpane";
     repo = "matcha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vhouvOZ39xgwN5IRoNl/MW6B/QJnqxAAIaEJ5LI9MSs=";
+    hash = "sha256-yVNlaIekx2NQuNn/+mVkv4zu0bWefDASh/m/fDGl05A=";
   };
 
   vendorHash = "sha256-HsMAU8XvAXqnUvr0DZ3rHeughkNZ3G9Td2DpqC9Kxz4=";
