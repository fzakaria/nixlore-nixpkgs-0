From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-qt: remove excess pixmaps folder
Date: Mon, 02 Mar 2026 20:31:15 +0000
Message-ID: <495945.patch.76576fe11657@nixpkgs.nixlore.dev>
In-Reply-To: <495945@nixpkgs.nixlore.dev>
References: <495945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495945/commits/76576fe1165798641510304acb067909442acf47
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-qt/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ne/neovim-qt/package.nix b/pkgs/by-name/ne/neovim-qt/package.nix
index 1af3a94b724f..4fd4d76470e9 100644
--- a/pkgs/by-name/ne/neovim-qt/package.nix
+++ b/pkgs/by-name/ne/neovim-qt/package.nix
@@ -27,7 +27,6 @@ stdenvNoCC.mkDerivation {
           --prefix PATH : ${neovim}/bin
 
         # link .desktop file
-        mkdir -p $out/share/pixmaps
         ln -s ${unwrapped}/share/applications $out/share/applications
         ln -s ${unwrapped}/share/icons $out/share/icons
       '';
