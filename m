From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: 20.3.3 -> 21.0
Date: Wed, 03 Jun 2026 22:32:30 +0000
Message-ID: <527765.patch.5ef9516d422f@nixpkgs.nixlore.dev>
In-Reply-To: <527765@nixpkgs.nixlore.dev>
References: <527765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527765/commits/5ef9516d422f9b69a8d7f04af428d3be378866d7
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://forum.blackmagicdesign.com/viewtopic.php?f=21&t=236904
---
 pkgs/by-name/da/davinci-resolve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 547132815133..f6b65293bf53 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -56,7 +56,7 @@ let
   davinci = (
     stdenv.mkDerivation rec {
       pname = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
-      version = "20.3.3";
+      version = "21.0";
 
       nativeBuildInputs = [
         appimageTools.appimage-exec
@@ -78,9 +78,9 @@ let
             outputHashAlgo = "sha256";
             outputHash =
               if studioVariant then
-                "sha256-q5VGp0kkno//nYtT82QDZDJG92uumAtomUK4B55795g="
+                "sha256-v6GoAHiAJ7CGU0LGbAjbWUyjqvdi4Tu4q9A4OblHI3o="
               else
-                "sha256-2pfJz71fS/oEmK3n4cESKb9EDYCeDBhbzGLgFpb+OLI=";
+                "sha256-wte3N9t3SVKIInZAI0JAZzr/t8CXdIJuBvHgpw1iUcU=";
 
             impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
