From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: Add adwaita-icon-theme to FHS environment
Date: Wed, 20 Aug 2025 23:31:53 +0000
Message-ID: <435431.patch.d7f50bf6605a@nixpkgs.nixlore.dev>
In-Reply-To: <435431@nixpkgs.nixlore.dev>
References: <435431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435431/commits/d7f50bf6605a248f28ef94ac973ed19fdc1a6896
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #435087
---
 pkgs/applications/misc/lutris/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index 0e3b8efc1b7a..af0a3989708a 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -22,6 +22,7 @@ let
       gnome-desktop
       libgnome-keyring
       webkitgtk_4_1
+      adwaita-icon-theme
     ];
   xorgDeps =
     pkgs: with pkgs.xorg; [
