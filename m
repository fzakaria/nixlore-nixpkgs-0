From: "45 IQ" <94076464+x45iq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Change executable name in package.nix to 'lycheeslicer'
Date: Fri, 20 Feb 2026 18:27:14 +0000
Message-ID: <492544.patch.fe78fed884f5@nixpkgs.nixlore.dev>
In-Reply-To: <492544@nixpkgs.nixlore.dev>
References: <492544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492544/commits/fe78fed884f5e76828b213144033add1fb46ea60
X-GitHub-Login: x45iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
