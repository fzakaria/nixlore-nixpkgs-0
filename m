From: "ChromaMaster" <dev@vateletin.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankama-launcher: 3.15.10 -> 3.15.20
Date: Sun, 29 Nov 2026 13:09:54 +0000
Message-ID: <595031.patch.a73df99e5130@nixpkgs.nixlore.dev>
In-Reply-To: <595031@nixpkgs.nixlore.dev>
References: <595031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595031/commits/a73df99e5130d6891fdfebbabae90f25d584acbf
X-GitHub-Login: ChromaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vlad Alexandru Teletin Tilimpea <dev@vateletin.es>
---
 pkgs/by-name/an/ankama-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
index 197d50bad995..c76490fa669b 100644
--- a/pkgs/by-name/an/ankama-launcher/package.nix
+++ b/pkgs/by-name/an/ankama-launcher/package.nix
@@ -5,15 +5,15 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "ankama-launcher";
-  version = "3.15.10";
+  version = "3.15.20";
 
   # The original URL for the launcher is:
   # https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage
   # As it does not encode the version, we use the wayback machine (web.archive.org) to get a fixed URL.
   # To update the client, head to web.archive.org and create a new snapshot of the download page.
   src = fetchurl {
-    url = "https://web.archive.org/web/20261102153315id_/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
-    hash = "sha256-JZRK3aZvo/oSrtLjJAIE7uEHwF0PhucjUwK7G840XKI=";
+    url = "https://web.archive.org/web/20261129143658id_/https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
+    hash = "sha256-ZnJXodXjO1MFnvcfJh0Dczupf4OK9JIqpPuq2ALfdMI=";
   };
 
   extraPkgs = pkgs: [ pkgs.wine ];
