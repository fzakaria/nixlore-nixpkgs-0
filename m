From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libconfig: 1.8.2 -> 1.8.3
Date: Thu, 22 Oct 2026 12:35:47 +0000
Message-ID: <577356.patch.616e4cd7969c@nixpkgs.nixlore.dev>
In-Reply-To: <577356@nixpkgs.nixlore.dev>
References: <577356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577356/commits/616e4cd7969c6dd2b3d17e35a90aa4ae8f3dbf66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libconfig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libconfig/package.nix b/pkgs/by-name/li/libconfig/package.nix
index d0c737104160..f8d33b409337 100644
--- a/pkgs/by-name/li/libconfig/package.nix
+++ b/pkgs/by-name/li/libconfig/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libconfig";
-  version = "1.8.2";
+  version = "1.8.3";
 
   src = fetchurl {
     url = "https://hyperrealm.github.io/libconfig/dist/libconfig-${finalAttrs.version}.tar.gz";
-    hash = "sha256-5Z/7kC3Vcx1dTk+4HTuYlpdhX+q3Lf18MGGBZ7kaQu4=";
+    hash = "sha256-DtPjfbEuOLb9fKhXdSg0EgQwadou3NsMDdz5FgpdzHE=";
   };
 
   inherit doCheck;
