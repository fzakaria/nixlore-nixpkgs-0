From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] js8call: move icon to spec-compliant location
Date: Sun, 01 Feb 2026 21:09:51 +0000
Message-ID: <486033.patch.cc2bcafce6c6@nixpkgs.nixlore.dev>
In-Reply-To: <486033@nixpkgs.nixlore.dev>
References: <486033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486033/commits/cc2bcafce6c623f7ca522e1d905504f0c83d4834
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
