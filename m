From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] orthorobot: make the desktop entry more detailed
Date: Mon, 29 Sep 2025 16:45:15 +0000
Message-ID: <447230.patch.c3c32b2932f0@nixpkgs.nixlore.dev>
In-Reply-To: <447230@nixpkgs.nixlore.dev>
References: <447230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447230/commits/c3c32b2932f0f8133e4d2768e9f86055bc452124
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/or/orthorobot/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/orthorobot/package.nix b/pkgs/by-name/or/orthorobot/package.nix
index 39fe0f7f0113..f0ebe6b1463c 100644
--- a/pkgs/by-name/or/orthorobot/package.nix
+++ b/pkgs/by-name/or/orthorobot/package.nix
@@ -34,10 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
       name = "orthorobot";
       exec = "orthorobot";
       icon = icon;
-      comment = "Robot game";
+      comment = "A perspective based puzzle game, where you flatten the view to move across gaps";
       desktopName = "Orthorobot";
-      genericName = "orthorobot";
-      categories = [ "Game" ];
+      genericName = "Perspective puzzle game";
+      categories = [
+        "Game"
+        "LogicGame"
+      ];
+      singleMainWindow = true;
     })
   ];
 
