From: "Samiser" <github@me.samiser.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noctalia-greeter: 1.6.0 -> 1.7.0
Date: Mon, 19 Oct 2026 11:03:30 +0000
Message-ID: <575952.patch.ddfa584cf90c@nixpkgs.nixlore.dev>
In-Reply-To: <575952@nixpkgs.nixlore.dev>
References: <575952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575952/commits/ddfa584cf90cb040569ea6e816cec1d1afabebab
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noctalia-dev/noctalia-greeter/compare/v1.6.0...v1.7.0
---
 pkgs/by-name/no/noctalia-greeter/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noctalia-greeter/package.nix b/pkgs/by-name/no/noctalia-greeter/package.nix
index 474c37db2488..8c4c7d3333ec 100644
--- a/pkgs/by-name/no/noctalia-greeter/package.nix
+++ b/pkgs/by-name/no/noctalia-greeter/package.nix
@@ -14,6 +14,7 @@
   freetype,
   glib,
   libGL,
+  libjxl,
   librsvg,
   libwebp,
   libxkbcommon,
@@ -32,7 +33,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "noctalia-greeter";
-  version = "1.6.0";
+  version = "1.7.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -41,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "noctalia-dev";
     repo = "noctalia-greeter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-agpHRmhsUL4ZNFseCNilGSiC/cc0S2tC1ZvC5rXmgtY=";
+    hash = "sha256-ILFIjvpGFxwt6y9GDESlNcVm2t0Q2Ku108vWiqCsWfM=";
   };
 
   nativeBuildInputs = [
@@ -58,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     glib
     libGL
+    libjxl
     librsvg
     libwebp
     libxkbcommon
@@ -85,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       dtomvan
+      pyrox0
       samiser
       spacedentist
     ];
