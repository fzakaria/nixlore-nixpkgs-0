From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windsend: move icons to spec-compliant location
Date: Tue, 17 Feb 2026 04:03:31 +0000
Message-ID: <491269.patch.f6791c2f5c38@nixpkgs.nixlore.dev>
In-Reply-To: <491269@nixpkgs.nixlore.dev>
References: <491269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491269/commits/f6791c2f5c3876fe80f7ad80c66b857c7cd526aa
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windsend/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/windsend/package.nix b/pkgs/by-name/wi/windsend/package.nix
index e67a3beae31c..dc8ba2e404a9 100644
--- a/pkgs/by-name/wi/windsend/package.nix
+++ b/pkgs/by-name/wi/windsend/package.nix
@@ -35,7 +35,7 @@ flutter338.buildFlutterApplication rec {
   ];
 
   postInstall = ''
-    install -Dm644 ../../app_icon/web/icon-512.png $out/share/pixmaps/windsend.png
+    install -Dm644 ../../app_icon/web/icon-512.png $out/share/icons/hicolor/512x512/apps/windsend.png
   '';
 
   passthru.updateScript = ./update.sh;
