From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] catppuccin: update metadata.homepage
Date: Tue, 07 Oct 2025 12:49:04 +0000
Message-ID: <449495.patch.004eb0f022ce@nixpkgs.nixlore.dev>
In-Reply-To: <449495@nixpkgs.nixlore.dev>
References: <449495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449495/commits/004eb0f022ce3a09711e2b57875592ba38bfd9be
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/catppuccin/catppuccin -> https://catppuccin.com
---
 pkgs/by-name/ca/catppuccin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/catppuccin/package.nix b/pkgs/by-name/ca/catppuccin/package.nix
index 89ce3150f6c3..00b3d0b3477e 100644
--- a/pkgs/by-name/ca/catppuccin/package.nix
+++ b/pkgs/by-name/ca/catppuccin/package.nix
@@ -331,7 +331,7 @@ lib.checkListOfEnum "${pname}: variant" validVariants [ variant ] lib.checkListO
 
     meta = {
       description = "Soothing pastel themes";
-      homepage = "https://github.com/catppuccin/catppuccin";
+      homepage = "https://catppuccin.com";
       license = lib.licenses.mit;
       platforms = lib.platforms.all;
       maintainers = [ lib.maintainers.khaneliman ];
