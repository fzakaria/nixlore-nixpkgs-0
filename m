From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] izrss: 0.4.0 -> 0.5.2
Date: Sun, 08 Nov 2026 20:06:10 +0000
Message-ID: <585081.patch.912100e43b02@nixpkgs.nixlore.dev>
In-Reply-To: <585081@nixpkgs.nixlore.dev>
References: <585081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585081/commits/912100e43b02e42d02c319b28a659d40cf0ad5a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iz/izrss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/iz/izrss/package.nix b/pkgs/by-name/iz/izrss/package.nix
index 80d20da83842..313b64e1045f 100644
--- a/pkgs/by-name/iz/izrss/package.nix
+++ b/pkgs/by-name/iz/izrss/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "izrss";
-  version = "0.4.0";
+  version = "0.5.2";
 
   src = fetchFromGitHub {
     owner = "isabelroses";
     repo = "izrss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8eHUskfsdymVTYt5V/f75vKsvmuZz/CNGqbthSQrHow=";
+    hash = "sha256-WVbuT33EHz/wNyOLguaV8vgtSstEKm35DkGEISldz+s=";
   };
 
   ldflags = [
@@ -20,7 +20,7 @@ buildGoModule (finalAttrs: {
     "-X main.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-NP363PtrTcI1EubIBJEoMCTkHCGsNRM8fY2fgwSlz5s=";
+  vendorHash = "sha256-PVrdIpyNF9FwnG1jmBQPdE/CHxGZGUSbNTPeo7uWvvw=";
 
   meta = {
     description = "RSS feed reader for the terminal written in Go";
