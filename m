From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aseprite: add iamanaws as maintainer
Date: Wed, 07 Jan 2026 05:18:15 +0000
Message-ID: <477632.patch.881498c0e746@nixpkgs.nixlore.dev>
In-Reply-To: <477632@nixpkgs.nixlore.dev>
References: <477632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477632/commits/881498c0e7466a36a9a106a04b3214fe1cdc0772
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aseprite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 44ca288f6f38..26e6af31cb51 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -171,7 +171,7 @@ clangStdenv.mkDerivation (finalAttrs: {
                 - Pixel-art specific tools like filled Contour, Polygon, Shading mode, etc.
                 - Onion skinning.
     '';
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.iamanaws ];
     platforms = lib.platforms.linux;
     mainProgram = "aseprite";
   };
