From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fotowall: 1.1.3 -> 1.1.4
Date: Thu, 03 Sep 2026 08:06:47 +0000
Message-ID: <559423.patch.a3649bb00de7@nixpkgs.nixlore.dev>
In-Reply-To: <559423@nixpkgs.nixlore.dev>
References: <559423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559423/commits/a3649bb00de7ae88c8f0f6249f93273693365e87
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add darwin support
---
 pkgs/by-name/fo/fotowall/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/fotowall/package.nix b/pkgs/by-name/fo/fotowall/package.nix
index 80667be6dca3..4fa6ea9406bc 100644
--- a/pkgs/by-name/fo/fotowall/package.nix
+++ b/pkgs/by-name/fo/fotowall/package.nix
@@ -8,15 +8,15 @@
 
 stdenv.mkDerivation rec {
   pname = "fotowall";
-  version = "1.1.3";
+  version = "1.1.4";
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fotowall";
     repo = "fotowall";
-    rev = "v${version}";
-    hash = "sha256-u3EV8UzfESbhaIDLYimYnjDXiP0j04VKoqqO/NglFLA=";
+    tag = "v${version}";
+    hash = "sha256-9v8ybq+zKGiS5PT/88SYg9lXBclE3bj57FDL3uf4Eqc=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/fotowall/fotowall";
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
-    platforms = lib.platforms.linux;
     mainProgram = "fotowall";
   };
 }
