From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysdl3: 0.9.8b9 -> 0.9.9b0
Date: Sun, 02 Nov 2025 14:40:55 +0000
Message-ID: <457815.patch.a2ed6e9a465c@nixpkgs.nixlore.dev>
In-Reply-To: <457815@nixpkgs.nixlore.dev>
References: <457815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457815/commits/a2ed6e9a465cacc0f41b58c8b74995add7f8a868
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl3/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
index 3df4aab1fd9d..7c7aaa40f52e 100644
--- a/pkgs/development/python-modules/pysdl3/default.nix
+++ b/pkgs/development/python-modules/pysdl3/default.nix
@@ -18,19 +18,19 @@
 
 let
   dochash =
-    if stdenv.hostPlatform.isLinux then
-      "sha256-d2YQUBWRlDROwiDMJ5mQAR9o+cYsbv1jiulsr1SAaik="
-    else if stdenv.hostPlatform.isDarwin then
-      "sha256-eIzTsn4wYz7TEyWN8QssM7fxpMfz/ENlxDVUMz0Cm4c="
+    if stdenv.hostPlatform.isDarwin then
+      "sha256-VYhXZtwjU5TtZNh9TQw6Q1NPnccwetgqWKVa/16jWZ0="
+    else if stdenv.hostPlatform.isLinux then
+      "sha256-stGsowdt53RoV/5tR66ECvsYx+VkuaI1Jgb/JEwhD/A="
     else if stdenv.hostPlatform.isWindows then
-      "sha256-+iagR5jvpHi8WDh4/DO+GDP6jajEpZ6G1ROhM+zkSiw="
+      "sha256-l5J5nD6UqbIS71e/iCWaiVASMbJNdzdx+JZAN7VTRKc="
     else
       throw "PySDL3 does not support ${stdenv.hostPlatform.uname.system}";
   lib_ext = stdenv.hostPlatform.extensions.sharedLibrary;
 in
 buildPythonPackage rec {
   pname = "pysdl3";
-  version = "0.9.8b9";
+  version = "0.9.9b0";
   pyproject = true;
 
   pythonImportsCheck = [ "sdl3" ];
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     owner = "Aermoss";
     repo = "PySDL3";
     tag = "v${version}";
-    hash = "sha256-TpfMpp8CGb8lYALCWlMtyucxObDg1VYEvBW+mVHN9JM=";
+    hash = "sha256-E4eCgN8xorjY7usSWu7hWdnsvz7TUvi3fCZ/3GZ/nSQ=";
   };
 
   docfile = fetchurl {
