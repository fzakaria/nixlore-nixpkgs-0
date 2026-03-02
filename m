From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musicpod: move icon to spec-compliant location
Date: Mon, 02 Mar 2026 09:59:34 +0000
Message-ID: <495773.patch.47adf08ac510@nixpkgs.nixlore.dev>
In-Reply-To: <495773@nixpkgs.nixlore.dev>
References: <495773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495773/commits/47adf08ac5107137210320f891190a08d80cdf1a
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musicpod/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/musicpod/package.nix b/pkgs/by-name/mu/musicpod/package.nix
index ba206a778e0c..8424846ca1f9 100644
--- a/pkgs/by-name/mu/musicpod/package.nix
+++ b/pkgs/by-name/mu/musicpod/package.nix
@@ -46,7 +46,7 @@ flutter335.buildFlutterApplication rec {
 
   postInstall = ''
     install -Dm644 snap/gui/musicpod.desktop -t $out/share/applications
-    install -Dm644 snap/gui/musicpod.png -t $out/share/pixmaps
+    install -Dm644 snap/gui/musicpod.png -t $out/share/icons/hicolor/256x256/apps
   '';
 
   passthru = {
