From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqxp: 0.0.2 -> 0.0.3
Date: Wed, 27 May 2026 02:43:37 +0000
Message-ID: <524669.patch.2059d0775940@nixpkgs.nixlore.dev>
In-Reply-To: <524669@nixpkgs.nixlore.dev>
References: <524669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524669/commits/2059d07759407db2cca25fe8a32477381d33a33d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libqxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libqxp/package.nix b/pkgs/by-name/li/libqxp/package.nix
index 284ff72b3930..1e464cece4f0 100644
--- a/pkgs/by-name/li/libqxp/package.nix
+++ b/pkgs/by-name/li/libqxp/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libqxp";
-  version = "0.0.2";
+  version = "0.0.3";
 
   src = fetchzip {
     url = "https://dev-www.libreoffice.org/src/libqxp/libqxp-${finalAttrs.version}.tar.xz";
-    hash = "sha256-5AcZDdmowFbsl9xJ/CPXAUL5zSNu90HgX3V0V8Pt/Rw=";
+    hash = "sha256-cdf9URJUXANhTIbpmeBycaicmNb6YS4sOZc2u1lshUc=";
   };
 
   nativeBuildInputs = [ pkg-config ];
