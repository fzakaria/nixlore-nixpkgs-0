From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome-manuals: fix updateScript attrPath
Date: Fri, 20 Mar 2026 14:13:59 +0000
Message-ID: <501648.patch.bcb3cb550c60@nixpkgs.nixlore.dev>
In-Reply-To: <501648@nixpkgs.nixlore.dev>
References: <501648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501648/commits/bcb3cb550c60b433b6bd3018334753faadbb13ac
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-manuals/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-manuals/package.nix b/pkgs/by-name/gn/gnome-manuals/package.nix
index 16d40c101425..a325c0c8a503 100644
--- a/pkgs/by-name/gn/gnome-manuals/package.nix
+++ b/pkgs/by-name/gn/gnome-manuals/package.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = gnome.updateScript {
     packageName = "manuals";
+    attrPath = "gnome-manuals";
   };
 
   meta = {
