From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/25] fcitx5-mcbopomofo: remove superfluous definition of CMAKE_BUILD_TYPE
Date: Fri, 28 Aug 2026 02:32:44 +0000
Message-ID: <557230.patch.0d57f294abe0@nixpkgs.nixlore.dev>
In-Reply-To: <557230@nixpkgs.nixlore.dev>
References: <557230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557230/commits/0d57f294abe0509234ebceffabb1ca7a51c0aa06
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
index ad38ec542fd6..60925652fd78 100644
--- a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
@@ -43,10 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
