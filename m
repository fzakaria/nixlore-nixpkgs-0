From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nosql-workbench: move icon to spec-compliant location
Date: Tue, 03 Mar 2026 23:57:57 +0000
Message-ID: <496391.patch.75f255e6f097@nixpkgs.nixlore.dev>
In-Reply-To: <496391@nixpkgs.nixlore.dev>
References: <496391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496391/commits/75f255e6f0977ed5d914c609c258e964bdfb0504
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nosql-workbench/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nosql-workbench/package.nix b/pkgs/by-name/no/nosql-workbench/package.nix
index d3d3d4c4f4b9..839673a63004 100644
--- a/pkgs/by-name/no/nosql-workbench/package.nix
+++ b/pkgs/by-name/no/nosql-workbench/package.nix
@@ -91,7 +91,7 @@ else
       ''
         # Install XDG Desktop file and its icon
         install -Dm444 ${appimageContents}/${internal_filename}.desktop -t $out/share/applications
-        install -Dm444 ${appimageContents}/${internal_filename}.png -t $out/share/pixmaps
+        install -Dm444 ${appimageContents}/${internal_filename}.png -t $out/share/icons/hicolor/512x512/apps
 
         # Replace wrong exec statement in XDG Desktop file
         substituteInPlace $out/share/applications/${internal_filename}.desktop \
