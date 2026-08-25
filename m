From: "Alexander Linder" <seine@eloque.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: remove qtwebengine dependency
Date: Tue, 25 Aug 2026 20:45:26 +0000
Message-ID: <556529.patch.37dfa97b18e5@nixpkgs.nixlore.dev>
In-Reply-To: <556529@nixpkgs.nixlore.dev>
References: <556529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556529/commits/37dfa97b18e5c38adfab28d581d18ae0a31b3f01
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-client/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index c0ace56f288f..a22aaf59207c 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtkeychain
     qt6Packages.qtsvg
     qt6Packages.qttools
-    qt6Packages.qtwebengine
     qt6Packages.qtwebsockets
     qt6Packages.qtwayland
     sqlite
