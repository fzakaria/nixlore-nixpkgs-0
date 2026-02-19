From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tutanota-desktop: move icon to spec-compliant location
Date: Thu, 19 Feb 2026 01:19:33 +0000
Message-ID: <491940.patch.f3cfdf3d0f47@nixpkgs.nixlore.dev>
In-Reply-To: <491940@nixpkgs.nixlore.dev>
References: <491940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491940/commits/f3cfdf3d0f4747a54efdca6106c2a5cb07d22d7c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index ad3159c5b747..7c445f261307 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -25,7 +25,6 @@ appimageTools.wrapType2 rec {
     in
     ''
       install -Dm 444 ${appimageContents}/tutanota-desktop.desktop -t $out/share/applications
-      install -Dm 444 ${appimageContents}/tutanota-desktop.png -t $out/share/pixmaps
       cp -r ${appimageContents}/usr/share/icons/. $out/share/icons
 
       substituteInPlace $out/share/applications/tutanota-desktop.desktop \
