From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmspack: 0.11alpha -> 0.12alpha (#581372, #596240)
Date: Fri, 04 Dec 2026 11:08:17 +0000
Message-ID: <597460.patch.73331149756b@nixpkgs.nixlore.dev>
In-Reply-To: <597460@nixpkgs.nixlore.dev>
References: <597460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597460/commits/73331149756b47150162141d11a16fd09cafd0b8
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libmspack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmspack/package.nix b/pkgs/by-name/li/libmspack/package.nix
index e53d57918aee..0dd06d6b1ea7 100644
--- a/pkgs/by-name/li/libmspack/package.nix
+++ b/pkgs/by-name/li/libmspack/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmspack";
-  version = "0.11alpha";
+  version = "0.12alpha";
 
   src = fetchurl {
     url = "https://www.cabextract.org.uk/libmspack/libmspack-${finalAttrs.version}.tar.gz";
-    hash = "sha256-cN0fsvCuzDZ5G3Gh4YQOYhcweeraoIEZLRwyOg7uohs=";
+    hash = "sha256-GDTRB5pujblUb6ldOh/Cz2dhJKimC73X8wsttOtK1oM=";
   };
 
   meta = {
