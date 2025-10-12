From: =?utf-8?q?Ramona_=C5=81uczkiewicz?= <ja@agares.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lidarr: add maintainer ramonacat
Date: Sun, 12 Oct 2025 10:37:43 +0000
Message-ID: <451297.patch.d555c0f6bc6a@nixpkgs.nixlore.dev>
In-Reply-To: <451297@nixpkgs.nixlore.dev>
References: <451297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451297/commits/d555c0f6bc6a1fa1f35e1cbb066dd4e73681c9de
X-GitHub-Login: ramonacat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lidarr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index eff3d6a48bfa..efc89d0b9778 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     description = "Usenet/BitTorrent music downloader";
     homepage = "https://lidarr.audio/";
     license = licenses.gpl3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ramonacat ];
     mainProgram = "Lidarr";
     platforms = [
       "x86_64-linux"
