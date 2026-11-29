From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nanosaur: 1.4.4-unstable-2024-04-06 -> 1.4.4-unstable-2026-04-27
Date: Sun, 29 Nov 2026 14:31:33 +0000
Message-ID: <595057.patch.0209d65e06d8@nixpkgs.nixlore.dev>
In-Reply-To: <595057@nixpkgs.nixlore.dev>
References: <595057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595057/commits/0209d65e06d898cdea7d286860136dfffb6605b0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/na/nanosaur/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/nanosaur/package.nix b/pkgs/by-name/na/nanosaur/package.nix
index a60568055473..025e692e31cf 100644
--- a/pkgs/by-name/na/nanosaur/package.nix
+++ b/pkgs/by-name/na/nanosaur/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  SDL2,
+  sdl3,
   libGL,
   cmake,
   makeWrapper,
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "nanosaur";
-  version = "1.4.4-unstable-2024-04-06";
+  version = "1.4.4-unstable-2026-04-27";
 
   src = fetchFromGitHub {
     owner = "jorio";
     repo = "nanosaur";
-    rev = "4f2612f81697a0852f63fa2ea1ac80892f8a5a9c";
-    hash = "sha256-MQmlZbsQSREAIqKXyIIOF6Psa1rqY/iUsBHpeKGekBI=";
+    rev = "29c451b8cedd2febaf0d0d6b09b678e08d42c926";
+    hash = "sha256-TbbqGF8CNI9bXr7mBZu6H4DigS2EtO66MuRtbDdxl0s=";
     fetchSubmodules = true;
   };
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     makeWrapper
   ];
   buildInputs = [
-    SDL2
+    sdl3
     libGL
   ];
 
