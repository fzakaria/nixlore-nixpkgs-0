From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lens: 2026.11.91422 -> 2026.11.261430
Date: Sat, 05 Dec 2026 19:58:44 +0000
Message-ID: <598083.patch.a5ef324609ce@nixpkgs.nixlore.dev>
In-Reply-To: <598083@nixpkgs.nixlore.dev>
References: <598083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598083/commits/a5ef324609ceba816445038f19da08a3193215fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
index 6134b79944a5..8df533e6c74b 100644
--- a/pkgs/by-name/le/lens/package.nix
+++ b/pkgs/by-name/le/lens/package.nix
@@ -8,16 +8,16 @@
 let
 
   pname = "lens-desktop";
-  version = "2026.11.91422";
+  version = "2026.11.261430";
 
   sources = {
     x86_64-linux = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest.x86_64.AppImage";
-      hash = "sha512-uAD0Ikh6K67mqwDymu0D0MeWL3XBhn+kVSvMPhTWbKnqtiQmDxj1KG21NMw8y+duZMoDQrp5fsR8oneOIA2LQQ==";
+      hash = "sha512-n9RUlYffMKDjZrIGjBsru4/+LFgp/bVi9tVWnYl0/mS6YGYLNaPGAZi0GYZeNxaji7PmRi2fLwWetzQ5KTKa8g==";
     };
     aarch64-darwin = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest-arm64.dmg";
-      hash = "sha512-MPmq30YrYxTho+FBXFe6eBKWibpaFxFSzxHJSWNbwg+mxKDWnAm3Bki9RmWCuyPoRXdiJktn3uPa/HO1ShwNyQ==";
+      hash = "sha512-MSNWiCfmdRZz8o6rSz5PsS6IgfBdvyyRn/aOEBVx2ZZBEZ3SUsQaICp9BfdKYQieWudEy72AShUSNugOmYjwaA==";
     };
   };
 
