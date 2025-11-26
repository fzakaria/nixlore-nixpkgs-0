From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: 4.0.1 -> 4.0.2
Date: Wed, 26 Nov 2025 17:08:49 +0000
Message-ID: <465313.patch.1d0a5c782ff0@nixpkgs.nixlore.dev>
In-Reply-To: <465313@nixpkgs.nixlore.dev>
References: <465313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465313/commits/1d0a5c782ff0a254d01740586ebbe5832e7f2ff3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nextcloud-releases/desktop/compare/v4.0.1...v4.0.2

Changelog: https://github.com/nextcloud/desktop/releases/tag/v4.0.2
---
 pkgs/by-name/ne/nextcloud-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index bae7b6f8ec51..c1b37a27669d 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation rec {
   pname = "nextcloud-client";
-  version = "4.0.1";
+  version = "4.0.2";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     owner = "nextcloud-releases";
     repo = "desktop";
     tag = "v${version}";
-    hash = "sha256-5E4VB+wZQfB8zkFtNrzpCv47iCpk6XS4rCkDKoU0JhM=";
+    hash = "sha256-SOkw30yBD5iNt4BdfVF5n2s27x8UrZNCEgCUf8ugBR0=";
   };
 
   patches = [
