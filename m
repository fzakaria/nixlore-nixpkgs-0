From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] CuboCore.coretoppings: replace v4l-utils with libv4l
Date: Tue, 14 Oct 2025 17:56:40 +0000
Message-ID: <452012.patch.3ce0ef75ae64@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012/commits/3ce0ef75ae6403c5db638ec26139d70b84f1a216
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this project only depends on the v4l libraries, not the utilities
---
 .../misc/cubocore-packages/coretoppings/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
index 8c42c4bc91b8..1f4eb2dad51a 100644
--- a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
@@ -6,7 +6,7 @@
   ffmpeg,
   cmake,
   ninja,
-  v4l-utils,
+  libv4l,
   grim,
   wf-recorder,
   libdbusmenu,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtconnectivity
     libdbusmenu
     ffmpeg
-    v4l-utils
+    libv4l
     grim
     wf-recorder
     playerctl
