From: "Maga" <magahupper25@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ankama-launcher: 3.14.9 -> 3.14.14
Date: Fri, 24 Apr 2026 15:21:13 +0000
Message-ID: <513107.patch.b2dafe7ca437@nixpkgs.nixlore.dev>
In-Reply-To: <513107@nixpkgs.nixlore.dev>
References: <513107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513107/commits/b2dafe7ca437dad7b8ab30ea75afa5ca3177c310
X-GitHub-Login: Maga-pium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ankama-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
index 39dc447a9d26..c0791db9e72e 100644
--- a/pkgs/by-name/an/ankama-launcher/package.nix
+++ b/pkgs/by-name/an/ankama-launcher/package.nix
@@ -5,15 +5,15 @@
 }:
 let
   pname = "ankama-launcher";
-  version = "3.14.9";
+  version = "3.14.14";
 
   # The original URL for the launcher is:
   # https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage
   # As it does not encode the version, we use the wayback machine (web.archive.org) to get a fixed URL.
   # To update the client, head to web.archive.org and create a new snapshot of the download page.
   src = fetchurl {
-    url = "https://web.archive.org/web/20260424144939/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
-    hash = "sha256-MkXOlMlBSVCgdxbtwlyO7XdCxY6ZSzuouLxbLelxrJ4=";
+    url = "https://web.archive.org/web/20260605015300/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
+    hash = "sha256-9w1ho9DZvDHXQbXjpMY1wnWDwYlMKO1igrJcCahQkVQ=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
