From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: 4.5.2 -> 4.6.0
Date: Sun, 05 Oct 2025 18:51:53 +0000
Message-ID: <448930.patch.eeac9f102e91@nixpkgs.nixlore.dev>
In-Reply-To: <448930@nixpkgs.nixlore.dev>
References: <448930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448930/commits/eeac9f102e91a75de4aca7a02364e3d9e4fc2d78
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index d0dc6f529558..a82fb72b741e 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "musescore";
-  version = "4.5.2-unstable-2025-07-03";
+  version = "4.6.0";
 
   src = fetchFromGitHub {
     owner = "musescore";
     repo = "MuseScore";
-    rev = "0ff2476af4e16286ee9f7cf2322715273a0117e0";
-    sha256 = "sha256-0ixQfAyAyRmuIrlPosCV/VucKJYYvxjL2o4pkVb5Sd8=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-+Kmx+jMbBaIzXdulj5tsusF0x9b6tZ6jOTjI+sLP1jU=";
   };
 
   cmakeFlags = [
@@ -168,6 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
       vandenoever
       doronbehar
       orivej
+      sarunint
     ];
     mainProgram = "mscore";
     platforms = platforms.unix;
