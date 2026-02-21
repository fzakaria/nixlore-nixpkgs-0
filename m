From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cro-mag-rally: move icon to spec-compliant location
Date: Sat, 21 Feb 2026 11:41:35 +0000
Message-ID: <492731.patch.60e74b5848af@nixpkgs.nixlore.dev>
In-Reply-To: <492731@nixpkgs.nixlore.dev>
References: <492731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492731/commits/60e74b5848afb6e8ba656947f608cf2f558ca4de
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cro-mag-rally/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cro-mag-rally/package.nix b/pkgs/by-name/cr/cro-mag-rally/package.nix
index 15096c8bd0e9..56ba7a79fbe3 100644
--- a/pkgs/by-name/cr/cro-mag-rally/package.nix
+++ b/pkgs/by-name/cr/cro-mag-rally/package.nix
@@ -37,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv Data ReadMe.txt $out/share/CroMagRally/
     install -Dm755 CroMagRally $out/bin/CroMagRally
     wrapProgram $out/bin/CroMagRally --chdir $out/share/CroMagRally
-    install -Dm644 ${finalAttrs.src}/packaging/io.jor.cromagrally.desktop $out/share/applications/cromagrally.desktop
-    install -Dm644 ${finalAttrs.src}/packaging/io.jor.cromagrally.png $out/share/pixmaps/io.jor.cromagrally.png
+    install -Dm644 ../packaging/io.jor.cromagrally.desktop $out/share/applications/cromagrally.desktop
+    install -Dm644 ../packaging/io.jor.cromagrally.png -t $out/share/icons/hicolor/256x256/apps/
 
     runHook postInstall
   '';
