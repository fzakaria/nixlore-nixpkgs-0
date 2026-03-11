From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tixati: move icon to spec-compliant location
Date: Wed, 11 Mar 2026 17:48:40 +0000
Message-ID: <498969.patch.ccd587fe56e3@nixpkgs.nixlore.dev>
In-Reply-To: <498969@nixpkgs.nixlore.dev>
References: <498969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498969/commits/ccd587fe56e305154f3f4c9df3501c27556ea4d1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tixati/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tixati/package.nix b/pkgs/by-name/ti/tixati/package.nix
index eb00ff451265..b9855e6566e7 100644
--- a/pkgs/by-name/ti/tixati/package.nix
+++ b/pkgs/by-name/ti/tixati/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     install -Dm755 tixati $out/bin/tixati
-    install -Dm644 tixati.png $out/share/pixmaps/tixati.png
+    install -Dm644 tixati.png -t $out/share/icons/hicolor/48x48/apps
     install -Dm644 tixati.desktop $out/share/applications/tixati.desktop
 
     runHook postInstall
