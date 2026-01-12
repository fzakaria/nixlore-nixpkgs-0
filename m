From: "Michael Farber Brodsky" <misha@farbebrodsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gruvbox-plus-icons: add light theme
Date: Mon, 12 Jan 2026 17:55:42 +0000
Message-ID: <479432.patch.a05074f4a665@nixpkgs.nixlore.dev>
In-Reply-To: <479432@nixpkgs.nixlore.dev>
References: <479432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479432/commits/a05074f4a66585e06295e85ada180ad823751b58
X-GitHub-Login: farberbrodsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gruvbox-plus-icons/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
index b0b8591bca1b..8dcf786dc094 100644
--- a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
+++ b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
@@ -36,9 +36,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir -p $out/share/icons
     cp -r Gruvbox-Plus-Dark $out/share/icons/
+    cp -r Gruvbox-Plus-Light $out/share/icons/
     patchShebangs scripts/folders-color-chooser
     ./scripts/folders-color-chooser -c ${folder-color}
     gtk-update-icon-cache $out/share/icons/Gruvbox-Plus-Dark
+    gtk-update-icon-cache $out/share/icons/Gruvbox-Plus-Light
 
     runHook postInstall
   '';
