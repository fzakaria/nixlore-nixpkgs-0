From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8189es: 2025-04-29 -> 2025-09-26
Date: Tue, 11 Nov 2025 05:50:24 +0000
Message-ID: <460572.patch.48fa66b0c712@nixpkgs.nixlore.dev>
In-Reply-To: <460572@nixpkgs.nixlore.dev>
References: <460572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460572/commits/48fa66b0c712affa591b379815a0923d25d284e2
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jwrdegoede/rtl8189ES_linux/compare/7b43c5c7971eabea263dc2b6cc0928b84323f310...0a5d04114fac3c9f48a343cb905fbb6a3f9f5df5

- Update to the latest upstream version.

- This update adds fixes for Linux kernels 6.16 and 6.17.
---
 pkgs/os-specific/linux/rtl8189es/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8189es/default.nix b/pkgs/os-specific/linux/rtl8189es/default.nix
index 189003f586d9..66cf0d8b0a9c 100644
--- a/pkgs/os-specific/linux/rtl8189es/default.nix
+++ b/pkgs/os-specific/linux/rtl8189es/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   name = "rtl8189es-${kernel.version}-${version}";
-  version = "2025-04-29";
+  version = "2025-09-26";
 
   src = fetchFromGitHub {
     owner = "jwrdegoede";
     repo = "rtl8189ES_linux";
-    rev = "7b43c5c7971eabea263dc2b6cc0928b84323f310";
-    sha256 = "sha256-1BCrMJlXswVZrnbulrF2m0lh7jw8PgHzYPkLk6Stbx8=";
+    rev = "0a5d04114fac3c9f48a343cb905fbb6a3f9f5df5";
+    hash = "sha256-cGPjA5Az0EEbPGG0KfgAqdhbLj54BxoIohWmcR10vPI=";
   };
 
   nativeBuildInputs = [
