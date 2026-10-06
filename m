From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmium-tool: fix license
Date: Tue, 06 Oct 2026 20:24:00 +0000
Message-ID: <571029.patch.d6a4a20324b5@nixpkgs.nixlore.dev>
In-Reply-To: <571029@nixpkgs.nixlore.dev>
References: <571029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571029/commits/d6a4a20324b55c4a52836aa49904343f1dad63de
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/os/osmium-tool/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/os/osmium-tool/package.nix b/pkgs/by-name/os/osmium-tool/package.nix
index 0d6e69ac720a..05b479d21564 100644
--- a/pkgs/by-name/os/osmium-tool/package.nix
+++ b/pkgs/by-name/os/osmium-tool/package.nix
@@ -57,11 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multipurpose command line tool for working with OpenStreetMap data based on the Osmium library";
     homepage = "https://osmcode.org/osmium-tool/";
     changelog = "https://github.com/osmcode/osmium-tool/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = with lib.licenses; [
-      gpl3Plus
-      mit
-      bsd3
-    ];
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ das-g ];
     teams = [ lib.teams.geospatial ];
     mainProgram = "osmium";
