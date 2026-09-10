From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noctalia-greeter: 1.3.1 -> 1.5.0
Date: Thu, 10 Sep 2026 15:29:32 +0000
Message-ID: <561944.patch.3999fbb06b46@nixpkgs.nixlore.dev>
In-Reply-To: <561944@nixpkgs.nixlore.dev>
References: <561944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561944/commits/3999fbb06b46f76f863eb7be38c7ee0c0d796880
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires libxml2 now, per upstream
---
 pkgs/by-name/no/noctalia-greeter/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia-greeter/package.nix b/pkgs/by-name/no/noctalia-greeter/package.nix
index 22ce1b6a3a00..d3951e5f4394 100644
--- a/pkgs/by-name/no/noctalia-greeter/package.nix
+++ b/pkgs/by-name/no/noctalia-greeter/package.nix
@@ -17,6 +17,7 @@
   librsvg,
   libwebp,
   libxkbcommon,
+  libxml2,
   nlohmann_json,
   pango,
   stb,
@@ -31,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "noctalia-greeter";
-  version = "1.3.1";
+  version = "1.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "noctalia-dev";
     repo = "noctalia-greeter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1ZdtgBwndNHDltX8J7DLLl2/LBgywQhmt1JNcanfeMA=";
+    hash = "sha256-JgPgbmlUOKlgCX/KDfRF+z9ID80+Q7CcdaJFh5eaFjU=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     libwebp
     libxkbcommon
+    libxml2
     nlohmann_json
     pango
     stb
