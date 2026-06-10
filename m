From: "Sir0ne" <vivian@hausofwong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fcitx5-ilo-sitelen: init at 0-unstable-2023-02-14
Date: Wed, 10 Jun 2026 09:34:18 +0000
Message-ID: <530279.patch.4d8664d63e08@nixpkgs.nixlore.dev>
In-Reply-To: <530279@nixpkgs.nixlore.dev>
References: <530279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530279/commits/4d8664d63e08466f03213cb0b3c4ba7317eaae1e
X-GitHub-Login: Sir0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
index 8657f0f24851..232234f050aa 100644
--- a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
+++ b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
@@ -4,10 +4,10 @@
   fetchFromGitHub,
   fcitx5,
   cmake,
-  pkg-config
+  pkg-config,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "fcitx5-ilo-sitelen";
   version = "0-unstable-2023-2-14";
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "42be249c27efc21173984bf538e94ba5bb130695";
     hash = "sha256-caQVPBPuZjOwbtcDhxAdmG7PHXe50OeSLkSBoCtMcrQ=";
   };
-  
+
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
   ];
@@ -38,4 +38,4 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
   };
-})
+}
