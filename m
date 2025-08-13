From: "Matt" <mattdef@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update package.nix - Add maintener
Date: Wed, 13 Aug 2025 22:17:36 +0000
Message-ID: <433510.patch.5cfce8e19a36@nixpkgs.nixlore.dev>
In-Reply-To: <433510@nixpkgs.nixlore.dev>
References: <433510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433510/commits/5cfce8e19a36db54f41ebde6957040097fcfc082
X-GitHub-Login: mattdef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustrland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustrland/package.nix b/pkgs/by-name/ru/rustrland/package.nix
index d272a975dba9..37b699c92172 100644
--- a/pkgs/by-name/ru/rustrland/package.nix
+++ b/pkgs/by-name/ru/rustrland/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Rust-powered window management for Hyprland";
     homepage = "https://github.com/mattdef/rustrland";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ]; # FIXME: Add yourself as a maintainers
+    maintainers = with lib.maintainers; [ "mattdef" ];
     mainProgram = "rustrland";
   };
 })
