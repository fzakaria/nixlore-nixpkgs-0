From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cie-middleware-linux: move icon to spec-compliant location
Date: Thu, 19 Feb 2026 00:54:21 +0000
Message-ID: <491932.patch.54a6b32d780b@nixpkgs.nixlore.dev>
In-Reply-To: <491932@nixpkgs.nixlore.dev>
References: <491932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491932/commits/54a6b32d780b031905d4854972e9722f193f20bd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cie-middleware-linux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/cie-middleware-linux/package.nix b/pkgs/by-name/ci/cie-middleware-linux/package.nix
index 6458e211f7d8..517cda05f5b7 100644
--- a/pkgs/by-name/ci/cie-middleware-linux/package.nix
+++ b/pkgs/by-name/ci/cie-middleware-linux/package.nix
@@ -126,7 +126,7 @@ stdenv.mkDerivation {
 
     # Install other files
     install -Dm644 data/app.m0rf30.cieid.desktop -t "$out/share/applications"
-    install -Dm755 data/app.m0rf30.cieid.svg -t "$out/share/pixmaps"
+    install -Dm755 data/app.m0rf30.cieid.svg -t "$out/share/icons/hicolor/scalable/apps"
     install -Dm644 LICENSE "$out/share/licenses/cieid/LICENSE"
   '';
 
