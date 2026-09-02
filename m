From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-online-accounts-gtk: set meta.mainProgram
Date: Wed, 02 Sep 2026 22:59:17 +0000
Message-ID: <559315.patch.30e369255f4c@nixpkgs.nixlore.dev>
In-Reply-To: <559315@nixpkgs.nixlore.dev>
References: <559315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559315/commits/30e369255f4c14429a69bfc39c1f9aae13683ee0
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix b/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
index 73299e215032..063bd081573f 100644
--- a/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
+++ b/pkgs/by-name/gn/gnome-online-accounts-gtk/package.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    mainProgram = "gnome-online-accounts-gtk";
     description = "Online accounts configuration utility";
     homepage = "https://github.com/xapp-project/gnome-online-accounts-gtk";
     license = lib.licenses.gpl3Plus;
