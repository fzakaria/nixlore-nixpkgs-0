From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] super-productivity: add tebriel as maintainer
Date: Thu, 18 Dec 2025 16:13:37 +0000
Message-ID: <472091.patch.87e0d7f4b4f6@nixpkgs.nixlore.dev>
In-Reply-To: <472091@nixpkgs.nixlore.dev>
References: <472091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472091/commits/87e0d7f4b4f6f456b96b8c179ab3bc4b8d04e0cf
X-GitHub-Login: tebriel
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
