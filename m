From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lark-cli: 1.0.99 -> 1.0.100
Date: Wed, 18 Nov 2026 16:14:21 +0000
Message-ID: <589977.patch.e90a812bbcbc@nixpkgs.nixlore.dev>
In-Reply-To: <589977@nixpkgs.nixlore.dev>
References: <589977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589977/commits/e90a812bbcbc3eab66dc317dc02d4a73fd583e4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lark-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index 23009e0dd3aa..c0f8a15ad402 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "lark-cli";
-  version = "1.0.99";
+  version = "1.0.100";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "larksuite";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9QRpUgsoUSCArlXMh8dRaVIeqV+HtTgoUuxI9uZvhRY=";
+    hash = "sha256-MU99dRgey9VtVXfXx1vVVnK2ysk5HEE/65w8hvy2PZI=";
   };
 
   vendorHash = "sha256-5ecTHuvSeSUVVC3hI/nzZsRFjl7ppgTY3NHuHB4pojA=";
