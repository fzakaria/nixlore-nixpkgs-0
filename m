From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermost-desktop: add yayayayaka to maintainers
Date: Mon, 27 Apr 2026 07:30:56 +0000
Message-ID: <513894.patch.15bf65754783@nixpkgs.nixlore.dev>
In-Reply-To: <513894@nixpkgs.nixlore.dev>
References: <513894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513894/commits/15bf657547839cdef32ab1c49f86e0a741d8440f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe4fc31d460434c76cf9ab825d7d91b8cbd1a4b3)
---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 14911d6e4cb6..0780b5e5aacf 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -103,6 +103,7 @@ buildNpmPackage rec {
     maintainers = with lib.maintainers; [
       joko
       liff
+      yayayayaka
     ];
   };
 }
