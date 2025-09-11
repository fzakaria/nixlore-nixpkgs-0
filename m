From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] fcitx5-mcbopomofo: remove unneeded cmake flag
Date: Thu, 11 Sep 2025 17:25:04 +0000
Message-ID: <442105.patch.a884993eb616@nixpkgs.nixlore.dev>
In-Reply-To: <442105@nixpkgs.nixlore.dev>
References: <442105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442105/commits/a884993eb6162e924f4227f6bf6640bc29af5855
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
index f0c5bdf8a228..efc5baa9266b 100644
--- a/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mcbopomofo/package.nix
@@ -40,10 +40,6 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
