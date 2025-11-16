From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firmware-manager: add xz for liblzma
Date: Sun, 16 Nov 2025 11:35:42 +0000
Message-ID: <462201.patch.d962b2bc3e9f@nixpkgs.nixlore.dev>
In-Reply-To: <462201@nixpkgs.nixlore.dev>
References: <462201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462201/commits/d962b2bc3e9f1c5d9063df666eb8d5de68ee4a99
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firmware-manager/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/firmware-manager/package.nix b/pkgs/by-name/fi/firmware-manager/package.nix
index 534c18095aa0..2c8949881e06 100644
--- a/pkgs/by-name/fi/firmware-manager/package.nix
+++ b/pkgs/by-name/fi/firmware-manager/package.nix
@@ -10,8 +10,8 @@
   udev,
   gtk3,
   wrapGAppsHook3,
+  xz, # for liblzma
 }:
-
 stdenv.mkDerivation rec {
   pname = "firmware-manager";
   version = "0.1.5";
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
     pkg-config
     rustPlatform.cargoSetupHook
     wrapGAppsHook3
+    xz
   ];
 
   buildInputs = [
