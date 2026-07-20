From: "brtz" <98821629+brtz-cs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] borealis-cursors: remove argrat from maintainers
Date: Mon, 20 Jul 2026 13:54:56 +0000
Message-ID: <543860.patch.60bae0e3205d@nixpkgs.nixlore.dev>
In-Reply-To: <543860@nixpkgs.nixlore.dev>
References: <543860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543860/commits/60bae0e3205dc5d5f0c306bae214f02b676f9502
X-GitHub-Login: brtz-cs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/borealis-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/borealis-cursors/package.nix b/pkgs/by-name/bo/borealis-cursors/package.nix
index 7fac2c932cd9..db9427173b90 100644
--- a/pkgs/by-name/bo/borealis-cursors/package.nix
+++ b/pkgs/by-name/bo/borealis-cursors/package.nix
@@ -29,6 +29,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.gnome-look.org/s/Gnome/p/1717914";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ argrat ];
+    maintainers = [ ];
   };
 })
