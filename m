From: "Jakob Wenzel" <git@jakobwenzel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roomarranger: 10.3.1 -> 10.3.4
Date: Thu, 05 Feb 2026 20:00:48 +0000
Message-ID: <487405.patch.9de7022f9aa8@nixpkgs.nixlore.dev>
In-Reply-To: <487405@nixpkgs.nixlore.dev>
References: <487405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487405/commits/9de7022f9aa8b83fc0e5706662a6c25487c73757
X-GitHub-Login: jakobwenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roomarranger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
index f785bdacd41d..e4663f40f232 100644
--- a/pkgs/by-name/ro/roomarranger/package.nix
+++ b/pkgs/by-name/ro/roomarranger/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "10.3.1";
+  version = "10.3.4";
 
   desktopItem = makeDesktopItem {
     type = "Application";
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://f000.backblazeb2.com/file/rooarr/rooarr${lib.versions.major version}${lib.versions.minor version}${lib.versions.patch version}-linux64.tar.gz";
-    hash = "sha256-J4/IsOH12CutjorGtZzKbL4uFYWd9SXmjNx32Vi5dr0=";
+    hash = "sha256-ck3te+arllKJW8j6ymgvckAtCPiQMkXNBoNkKspVwak=";
   };
 
   nativeBuildInputs = [
