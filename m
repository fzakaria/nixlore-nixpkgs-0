From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] super-productivity: add tebriel as maintainer
Date: Wed, 24 Dec 2025 02:03:20 +0000
Message-ID: <473739.patch.87e0d7f4b4f6@nixpkgs.nixlore.dev>
In-Reply-To: <473739@nixpkgs.nixlore.dev>
References: <473739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473739/commits/87e0d7f4b4f6f456b96b8c179ab3bc4b8d04e0cf
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ced6284b97530cd17542a47eb961e641117100a5)
---
 pkgs/by-name/su/super-productivity/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 777ee6009118..b4d163e4626f 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -170,6 +170,7 @@ buildNpmPackage rec {
     maintainers = with lib.maintainers; [
       offline
       pineapplehunter
+      tebriel
     ];
     mainProgram = "super-productivity";
   };
