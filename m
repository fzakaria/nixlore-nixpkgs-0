From: "Meow" <github@xela.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pegasus-frontend: 0-unstable-2024-11-11 -> 0-unstable-2025-03-02
Date: Thu, 05 Mar 2026 04:28:57 +0000
Message-ID: <496779.patch.7b1a7649c251@nixpkgs.nixlore.dev>
In-Reply-To: <496779@nixpkgs.nixlore.dev>
References: <496779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496779/commits/7b1a7649c2517756e6bd33eb8b0cfe61d754f08f
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index 942dc0b24d22..da8bcf78e833 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -7,17 +7,16 @@
   sqlite,
   libsForQt5,
 }:
-
 stdenv.mkDerivation {
   pname = "pegasus-frontend";
-  version = "0-unstable-2024-11-11";
+  version = "0-unstable-2025-03-02";
 
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "pegasus-frontend";
-    rev = "54362976fd4c6260e755178d97e9db51f7a896af";
+    rev = "7d08fdc5578c4cd499d696ea734809185c05a9c1";
     fetchSubmodules = true;
-    hash = "sha256-DqtkvDg0oQL9hGB+6rNXe3sDBywvnqy9N31xfyl6nbI=";
+    hash = "sha256-TBdmvCcIKfueTUxMzMvrle5+MRjjs4yDLTpKiQ2WUk0=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +32,7 @@ stdenv.mkDerivation {
       qtsvg
       qtgraphicaleffects
       qtx11extras
+      qtimageformats
     ])
     ++ [
       sqlite
