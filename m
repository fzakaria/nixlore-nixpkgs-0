From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent: add meta.changelog
Date: Tue, 17 Nov 2026 11:58:11 +0000
Message-ID: <589484.patch.a9e290155706@nixpkgs.nixlore.dev>
In-Reply-To: <589484@nixpkgs.nixlore.dev>
References: <589484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589484/commits/a9e2901557063091cf038acfde57e778bafadb88
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtorrent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 914f2a25b96b..85332e3c40be 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Ncurses client for libtorrent, ideal for use with screen, tmux, or dtach";
+    changelog = "https://github.com/rakshasa/rtorrent/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://rakshasa.github.io/rtorrent/";
     license = lib.licenses.gpl2Plus;
     mainProgram = "rtorrent";
