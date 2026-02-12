From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] js8call: move icon to spec-compliant location
Date: Thu, 12 Feb 2026 08:03:19 +0000
Message-ID: <489709.patch.db9af0250797@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709/commits/db9af0250797c649932ae551b9efef536b808bbe
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc2bcafce6c623f7ca522e1d905504f0c83d4834)
---
 pkgs/applications/radio/js8call/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
index 028ab8f245b1..fc7fa9564e32 100644
--- a/pkgs/applications/radio/js8call/default.nix
+++ b/pkgs/applications/radio/js8call/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   prePatch = ''
     substituteInPlace CMakeLists.txt \
         --replace "/usr/share/applications" "$out/share/applications" \
-        --replace "/usr/share/pixmaps" "$out/share/pixmaps" \
+        --replace "/usr/share/pixmaps" "$out/share/icons/hicolor/128x128/apps" \
         --replace "/usr/bin/" "$out/bin"
   '';
 
