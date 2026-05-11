From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockatrice: build with server
Date: Mon, 11 May 2026 17:15:18 +0000
Message-ID: <519078.patch.0a281facf8ad@nixpkgs.nixlore.dev>
In-Reply-To: <519078@nixpkgs.nixlore.dev>
References: <519078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519078/commits/0a281facf8ad652344c22db35139ae4227cf8539
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockatrice/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cockatrice/package.nix b/pkgs/by-name/co/cockatrice/package.nix
index 30eef9c9b64b..a93192ea8760 100644
--- a/pkgs/by-name/co/cockatrice/package.nix
+++ b/pkgs/by-name/co/cockatrice/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qtwebsockets
   ];
 
+  cmakeFlags = [ "-DWITH_SERVER=1" ];
+
   meta = {
     homepage = "https://github.com/Cockatrice/Cockatrice";
     description = "Cross-platform virtual tabletop for multiplayer card games";
