From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: fix WMClass to match icon with open window
Date: Sat, 06 Jun 2026 04:49:53 +0000
Message-ID: <528659.patch.b562bcf9fe5c@nixpkgs.nixlore.dev>
In-Reply-To: <528659@nixpkgs.nixlore.dev>
References: <528659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528659/commits/b562bcf9fe5cc6b28de0352931025a191f84b593
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In GNOME, when opening Joplin Desktop, the app displays a weird icon, detached from the app icon.

(cherry picked from commit da4a23fcd0cde2e092b94fb5d85577a93cbeea6a)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index ce1c3589d199..1e293c35de84 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -228,7 +228,7 @@ stdenv.mkDerivation (finalAttrs: {
       icon = "joplin";
       comment = "Joplin for Desktop";
       categories = [ "Office" ];
-      startupWMClass = "@joplin/app-desktop";
+      startupWMClass = "joplin-app-desktop";
       mimeTypes = [ "x-scheme-handler/joplin" ];
     })
   ];
