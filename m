From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimserver: 9.0.2 -> 9.0.3
Date: Fri, 03 Oct 2025 12:45:16 +0000
Message-ID: <448227.patch.1c61691d2e59@nixpkgs.nixlore.dev>
In-Reply-To: <448227@nixpkgs.nixlore.dev>
References: <448227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448227/commits/1c61691d2e5901713d8c1748a5f111ba2522f622
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimserver/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
index fe6e18c54940..2572dac47353 100644
--- a/pkgs/by-name/sl/slimserver/package.nix
+++ b/pkgs/by-name/sl/slimserver/package.nix
@@ -26,6 +26,7 @@ let
     ]
     ++ (lib.optional stdenv.hostPlatform.isLinux monkeysAudio)
   );
+
   libPath = lib.makeLibraryPath [
     zlib
     stdenv.cc.cc
@@ -33,13 +34,13 @@ let
 in
 perlPackages.buildPerlPackage rec {
   pname = "slimserver";
-  version = "9.0.2";
+  version = "9.0.3";
 
   src = fetchFromGitHub {
     owner = "LMS-Community";
     repo = "slimserver";
-    rev = version;
-    hash = "sha256-rwaHlNM5KGqvk8SAdinvCGT5+UUAU8I2jiN5Ine/eds=";
+    tag = version;
+    hash = "sha256-Yc/XBINSX1JN7lJn4fin4qcTUSF8Bg+FbFe23KlYkfs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
