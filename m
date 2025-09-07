From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keycloak: remove unneeded string concatenation
Date: Sun, 07 Sep 2025 15:10:00 +0000
Message-ID: <440968.patch.db6b050cf185@nixpkgs.nixlore.dev>
In-Reply-To: <440968@nixpkgs.nixlore.dev>
References: <440968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440968/commits/db6b050cf1851255a5ce75c51339ee3cb21bc024
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ke/keycloak/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 85730cbd8d43..a3299cd3b79f 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -63,8 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
   + ''
     ln -s ${junixsocket-common}/share/java/* providers/
     ln -s ${junixsocket-native-common}/share/java/* providers/
-  ''
-  + ''
     patchShebangs bin/kc.sh
     export KC_HOME_DIR=$(pwd)
     export KC_CONF_DIR=$(pwd)/conf
