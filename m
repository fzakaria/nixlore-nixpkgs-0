From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] jellyfin-desktop: Remove kranzes from maintainers
Date: Thu, 15 Jan 2026 09:09:06 +0000
Message-ID: <480301.patch.4b5a93e9ce6d@nixpkgs.nixlore.dev>
In-Reply-To: <480301@nixpkgs.nixlore.dev>
References: <480301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480301/commits/4b5a93e9ce6d1380889e3081a6912bdd590a4d9b
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/jellyfin-desktop/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/video/jellyfin-desktop/default.nix b/pkgs/applications/video/jellyfin-desktop/default.nix
index 2e3cbdbec819..8c69b74ca47a 100644
--- a/pkgs/applications/video/jellyfin-desktop/default.nix
+++ b/pkgs/applications/video/jellyfin-desktop/default.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation rec {
     ];
     maintainers = with lib.maintainers; [
       jojosch
-      kranzes
       paumr
     ];
     mainProgram = "jellyfin-desktop";
