From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-icon-picker: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 00:22:14 +0000
Message-ID: <496400.patch.4824260b6b53@nixpkgs.nixlore.dev>
In-Reply-To: <496400@nixpkgs.nixlore.dev>
References: <496400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496400/commits/4824260b6b534351825c22647247d9c2c9fea7f5
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-icon-picker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nw/nwg-icon-picker/package.nix b/pkgs/by-name/nw/nwg-icon-picker/package.nix
index 6a033e7a9b3d..0746fadc0915 100644
--- a/pkgs/by-name/nw/nwg-icon-picker/package.nix
+++ b/pkgs/by-name/nw/nwg-icon-picker/package.nix
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   postInstall = ''
-    install -Dm444 -t $out/share/pixmaps/ nwg-icon-picker.svg
+    install -Dm444 -t $out/share/icons/hicolor/scalable/apps/ nwg-icon-picker.svg
     install -Dm444 -t $out/share/applications/ nwg-icon-picker.desktop
   '';
 
