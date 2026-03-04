From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-clipman: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 00:18:58 +0000
Message-ID: <496398.patch.6327d410c961@nixpkgs.nixlore.dev>
In-Reply-To: <496398@nixpkgs.nixlore.dev>
References: <496398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496398/commits/6327d410c96132aaa81ea36147627bbca87b864d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-clipman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nw/nwg-clipman/package.nix b/pkgs/by-name/nw/nwg-clipman/package.nix
index 8770b6098145..806debb9e28d 100644
--- a/pkgs/by-name/nw/nwg-clipman/package.nix
+++ b/pkgs/by-name/nw/nwg-clipman/package.nix
@@ -50,7 +50,7 @@ python3Packages.buildPythonPackage rec {
 
   postInstall = ''
     install -Dm644 nwg-clipman.desktop -t $out/share/applications/
-    install -Dm644 nwg-clipman.svg -t $out/share/pixmaps/
+    install -Dm644 nwg-clipman.svg -t $out/share/icons/hicolor/scalable/apps/
   '';
 
   strictDeps = true;
