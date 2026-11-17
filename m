From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtorrent: add meta.changelog
Date: Tue, 17 Nov 2026 10:48:38 +0000
Message-ID: <589458.patch.a6423c4faf3b@nixpkgs.nixlore.dev>
In-Reply-To: <589458@nixpkgs.nixlore.dev>
References: <589458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589458/commits/a6423c4faf3b55fa3f78cf34361c7bb74b411fd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtorrent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 9349a47a3791..4af85849b67d 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Ncurses client for libtorrent, ideal for use with screen, tmux, or dtach";
+    changelog = "https://github.com/rakshasa/rtorrent/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://rakshasa.github.io/rtorrent/";
     license = lib.licenses.gpl2Plus;
     mainProgram = "rtorrent";
