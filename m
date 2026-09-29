From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] flatpak: 1.16.6 -> 1.18.0
Date: Tue, 29 Sep 2026 10:43:49 +0000
Message-ID: <568216.patch.384f2fe74c25@nixpkgs.nixlore.dev>
In-Reply-To: <568216@nixpkgs.nixlore.dev>
References: <568216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568216/commits/384f2fe74c25d4f83125ab622ab0b31b22d7fa78
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/flatpak/flatpak/releases/tag/1.18.0
Full diff: https://github.com/flatpak/flatpak/compare/1.16.6...1.18.0

IMHO we should backport this.

(cherry picked from commit 667699c78af08351fd7717aa1484512b72613d3b)
---
 pkgs/by-name/fl/flatpak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 5e9a0b3b2cff..54f07a4a6c8b 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -80,7 +80,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flatpak";
-  version = "1.16.6";
+  version = "1.18.0";
 
   # TODO: split out lib once we figure out what to do with triggerdir
   outputs = [
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
-    hash = "sha256-HmPn8/5EtgLzTZKm/kb9ijvGvpRgwDwmgeV5dsZY7sM=";
+    hash = "sha256-pYV6ZsQDndoF2SvcsrAz14jNJYlhAWfw7F8OyNT6xvI=";
   };
 
   patches = [
