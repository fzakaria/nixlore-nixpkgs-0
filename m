From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wayvr: 26.7.1 -> 26.8.0
Date: Mon, 17 Aug 2026 19:04:43 +0000
Message-ID: <553687.patch.e59ddbc14131@nixpkgs.nixlore.dev>
In-Reply-To: <553687@nixpkgs.nixlore.dev>
References: <553687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553687/commits/e59ddbc141315d889e9d712414a307b7c92bc4bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2aea93e065800ee03f0cfd73d55df085817d3a71)
---
 pkgs/by-name/wa/wayvr/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index dab03ad22a39..d120bb8db6ce 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -4,6 +4,7 @@
   dbus,
   fetchFromGitHub,
   lib,
+  libinput,
   libx11,
   libxext,
   libxrandr,
@@ -26,16 +27,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayvr";
-  version = "26.7.1";
+  version = "26.8.0";
 
   src = fetchFromGitHub {
     owner = "wlx-team";
     repo = "wayvr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SdHN3jDe2QJaRORy452RP7kTMxPOZOB/yjpApUOLhRU=";
+    hash = "sha256-0llU19bFJJ4yJvA6eGzOzyW8TnnurTS9js3/r+UAVCQ=";
   };
 
-  cargoHash = "sha256-eGmlFtlorKG7uygLer3UW6ERLQzdugoYyXVSC2sFh+k=";
+  cargoHash = "sha256-yUHLtB3/cBEWVAN1vuGLLlLFqJ25ucIy6qqInTGaOvA=";
 
   nativeBuildInputs = [
     pkg-config
@@ -46,6 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     alsa-lib
     dav1d
     dbus
+    libinput
     libx11
     libxext
     libxrandr
