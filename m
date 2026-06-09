From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hooky: 1.0.3 -> 1.0.4
Date: Tue, 09 Jun 2026 01:34:15 +0000
Message-ID: <529732.patch.fa61e63f2451@nixpkgs.nixlore.dev>
In-Reply-To: <529732@nixpkgs.nixlore.dev>
References: <529732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529732/commits/fa61e63f2451a515939d294a6bd7266f0bfe03fe
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index 9a087b351419..8d479b9efea9 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -11,20 +11,15 @@ in
 
 haskellPackages.mkDerivation {
   pname = "hooky";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "brandonchinn178";
     repo = "hooky";
-    rev = "5ce665f376bc80948f45764bf3f2e0d590245938";
-    hash = "sha256-w4sWD5dZTNKwrYhrJw9RcwGoeNxpJnm/6RRqYjiIiBg=";
+    rev = "281ec8b52f92bdbdad567d673cd5bb581dc6991b";
+    hash = "sha256-Salq9DuFc+V88tRhLN62GGKIhCCSznUsnr3TD5ivN/I=";
   };
 
-  postPatch = ''
-    substituteInPlace src/Hooky/Config.hs \
-      --replace-fail 'KDL.text' 'KDL.string'
-  '';
-
   isLibrary = true;
   isExecutable = true;
   libraryHaskellDepends = with haskellPackages; [
