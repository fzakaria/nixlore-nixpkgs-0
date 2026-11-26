From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matcha: 1.4.1 -> 1.5.0
Date: Thu, 26 Nov 2026 20:26:07 +0000
Message-ID: <593822.patch.5c64aa17a4c2@nixpkgs.nixlore.dev>
In-Reply-To: <593822@nixpkgs.nixlore.dev>
References: <593822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593822/commits/5c64aa17a4c296c342998b9a19558b110a1f4d4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
index 08e001654a9f..e49e145fffe0 100644
--- a/pkgs/by-name/ma/matcha/package.nix
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -14,13 +14,13 @@ buildGoLatestModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "matcha";
-  version = "1.4.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "floatpane";
     repo = "matcha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wyDn4iirLXMTGQPt2BB8RHjTXHaz+MTuiGCEZQj0yqo=";
+    hash = "sha256-vhouvOZ39xgwN5IRoNl/MW6B/QJnqxAAIaEJ5LI9MSs=";
   };
 
   vendorHash = "sha256-HsMAU8XvAXqnUvr0DZ3rHeughkNZ3G9Td2DpqC9Kxz4=";
