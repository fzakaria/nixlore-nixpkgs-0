From: "45 IQ" <94076464+x45iq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lycheeslicer: fix desktop file Exec path
Date: Fri, 20 Feb 2026 19:31:41 +0000
Message-ID: <492563.patch.721761653bc7@nixpkgs.nixlore.dev>
In-Reply-To: <492563@nixpkgs.nixlore.dev>
References: <492563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492563/commits/721761653bc7885d113d17129a60727398ca0b1c
X-GitHub-Login: x45iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .desktop file used Exec=lychee, but the actual binary is named
lycheeslicer. This prevented launching the application from the desktop
environment. Change to the correct executable name.
---
 pkgs/by-name/ly/lycheeslicer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 7bd68f32957f..6b1e6d5e868b 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -22,7 +22,7 @@ let
     comment = "All-in-one 3D slicer for Resin and Filament";
     desktopName = "LycheeSlicer";
     noDisplay = false;
-    exec = "lychee";
+    exec = "lycheeslicer";
     terminal = false;
     mimeTypes = [ "model/stl" ];
     categories = [ "Graphics" ];
