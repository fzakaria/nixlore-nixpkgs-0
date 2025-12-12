From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] roboto fonts url update
Date: Fri, 12 Dec 2025 18:50:54 +0000
Message-ID: <470216.patch.aa01abbd95a8@nixpkgs.nixlore.dev>
In-Reply-To: <470216@nixpkgs.nixlore.dev>
References: <470216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470216/commits/aa01abbd95a8bca2d35a040fb3140b2481094197
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update homepage for Roboto fonts package
---
 pkgs/by-name/ro/roboto-mono/package.nix | 2 +-
 pkgs/by-name/ro/roboto-slab/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roboto-mono/package.nix b/pkgs/by-name/ro/roboto-mono/package.nix
index eaadebdb5ea8..77cde639a0bd 100644
--- a/pkgs/by-name/ro/roboto-mono/package.nix
+++ b/pkgs/by-name/ro/roboto-mono/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://www.google.com/fonts/specimen/Roboto+Mono";
+    homepage = "https://fonts.google.com/specimen/Roboto+Mono";
     description = "Google Roboto Mono fonts";
     longDescription = ''
       Roboto Mono is a monospaced addition to the Roboto type family. Like
diff --git a/pkgs/by-name/ro/roboto-slab/package.nix b/pkgs/by-name/ro/roboto-slab/package.nix
index 616e7d483d2a..7e14f377c0d1 100644
--- a/pkgs/by-name/ro/roboto-slab/package.nix
+++ b/pkgs/by-name/ro/roboto-slab/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
   outputHash = "0g663npi5lkvwcqafd4cjrm90ph0nv1lig7d19xzfymnj47qpj8x";
 
   meta = {
-    homepage = "https://www.google.com/fonts/specimen/Roboto+Slab";
+    homepage = "https://fonts.google.com/specimen/Roboto+Slab";
     description = "Roboto Slab Typeface by Google";
     longDescription = ''
       Roboto has a dual nature. It has a mechanical skeleton and the forms
