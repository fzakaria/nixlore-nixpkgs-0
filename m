From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] hyprland-preview-share-picker: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:32 +0000
Message-ID: <571730.patch.1bdedba88872@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/1bdedba88872a381251fc9dbf4456f4fd56353d9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-preview-share-picker/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix b/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix
index e298a9b587c9..2364a19a0d4a 100644
--- a/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix
+++ b/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix
@@ -34,8 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk4-layer-shell
   ];
 
-  strictDeps = true;
-
   postInstall = ''
     $out/bin/hyprland-preview-share-picker schema > schema.json
     install -Dm0644 schema.json -t $out/share/hyprland-preview-share-picker
