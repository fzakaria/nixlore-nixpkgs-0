From: "Nico Bellack" <nico@bellack.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roomarranger: 10.3.4 -> 11.1.0
Date: Sun, 30 Aug 2026 18:39:49 +0000
Message-ID: <558128.patch.4cc32c51f1e8@nixpkgs.nixlore.dev>
In-Reply-To: <558128@nixpkgs.nixlore.dev>
References: <558128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558128/commits/4cc32c51f1e8c8bb531c5e074493905720ade44a
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roomarranger/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
index e4663f40f232..7dcccaa1228c 100644
--- a/pkgs/by-name/ro/roomarranger/package.nix
+++ b/pkgs/by-name/ro/roomarranger/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  version = "10.3.4";
+  version = "11.1.0";
 
   desktopItem = makeDesktopItem {
     type = "Application";
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://f000.backblazeb2.com/file/rooarr/rooarr${lib.versions.major version}${lib.versions.minor version}${lib.versions.patch version}-linux64.tar.gz";
-    hash = "sha256-ck3te+arllKJW8j6ymgvckAtCPiQMkXNBoNkKspVwak=";
+    hash = "sha256-ddNv4Tm5rHm+atwg7zPnqdyTN2ssBf+2tpzzUTbopws=";
   };
 
   nativeBuildInputs = [
