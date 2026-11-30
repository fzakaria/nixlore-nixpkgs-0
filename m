From: "Giorgio Gallo" <giorgio.gallo@bitnic.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crimson-pro: 0-unstable-2022-08-30 -> 0-unstable-2026-10-08
Date: Mon, 30 Nov 2026 14:36:07 +0000
Message-ID: <595590.patch.577e506e5ea7@nixpkgs.nixlore.dev>
In-Reply-To: <595590@nixpkgs.nixlore.dev>
References: <595590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595590/commits/577e506e5ea7bc01781f863b7e3d4911aec3ac97
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crimson-pro/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crimson-pro/package.nix b/pkgs/by-name/cr/crimson-pro/package.nix
index bd171e3e9218..a8758ca1d836 100644
--- a/pkgs/by-name/cr/crimson-pro/package.nix
+++ b/pkgs/by-name/cr/crimson-pro/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "crimson-pro";
-  version = "0-unstable-2022-08-30";
+  version = "0-unstable-2026-10-08";
 
   outputs = [
     "out"
@@ -17,12 +17,13 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "Fonthausen";
     repo = "CrimsonPro";
-    rev = "24e8f7bf59ec45d77c67879ad80d97e5f94c787b";
-    hash = "sha256-3zFB1AMcC7eNEVA2Mx1OE8rLN9zPzexZ3FtER9wH5ss=";
+    rev = "475ca6a0469ba2bd9c2a3bbf038957099392c04d";
+    hash = "sha256-sO5YQaaPqwpaNhuTQyWpH1rBpjHgvqMNkgv5mkGPImA=";
   };
 
   postPatch = ''
     rm Makefile
+    rm -fr old
   '';
 
   nativeBuildInputs = [ installFonts ];
