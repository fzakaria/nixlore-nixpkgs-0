From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typodermic-free-fonts: 2024-04 -> 2024-12
Date: Thu, 18 Dec 2025 23:39:53 +0000
Message-ID: <472220.patch.e0c7d96ad77d@nixpkgs.nixlore.dev>
In-Reply-To: <472220@nixpkgs.nixlore.dev>
References: <472220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472220/commits/e0c7d96ad77dd6c5b192ad96fb564806abe4f6f4
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typodermic-free-fonts/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ty/typodermic-free-fonts/package.nix b/pkgs/by-name/ty/typodermic-free-fonts/package.nix
index 554a369632f2..07b43ae4386e 100644
--- a/pkgs/by-name/ty/typodermic-free-fonts/package.nix
+++ b/pkgs/by-name/ty/typodermic-free-fonts/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation {
   pname = "typodermic-free-fonts";
-  version = "2024-04";
+  version = "2024-12";
 
   src = fetchzip {
-    url = "https://typodermicfonts.com/wp-content/uploads/2024/04/typodermic-free-fonts-2024b.zip";
-    hash = "sha256-EbK2wrYdIFmz/gdM+46CNb4Z21jrVYZMh+dtduwC8aI=";
+    url = "https://typodermicfonts.com/wp-content/uploads/2024/12/typodermic-free-fonts-2024d.zip";
+    hash = "sha256-tfv0PTu1gOWXxaoiQJNqnhJKGChGlGJqsqsb/xvBfGU=";
     curlOptsList = [
       "--user-agent"
       "Mozilla/5.0"
@@ -22,8 +22,8 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/share/fonts
-    cp -a "$src/Typodermic Fonts" "$out/share/fonts/opentype"
+    mkdir -p $out/share/fonts/opentype/
+    cp "$src/"*.otf $out/share/fonts/opentype/
     runHook postInstall
   '';
 
