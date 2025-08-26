From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: Add adwaita-icon-theme to FHS environment
Date: Tue, 26 Aug 2025 18:38:38 +0000
Message-ID: <437218.patch.29fd041e6037@nixpkgs.nixlore.dev>
In-Reply-To: <437218@nixpkgs.nixlore.dev>
References: <437218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437218/commits/29fd041e6037a4ace8bcc9fa05efda3c19416cf9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #435087

(cherry picked from commit d7f50bf6605a248f28ef94ac973ed19fdc1a6896)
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
