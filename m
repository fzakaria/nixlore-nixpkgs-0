From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: 1.8.0 -> 1.8.1
Date: Mon, 08 Dec 2025 17:00:07 +0000
Message-ID: <469038.patch.920084408a6e@nixpkgs.nixlore.dev>
In-Reply-To: <469038@nixpkgs.nixlore.dev>
References: <469038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469038/commits/920084408a6eda86be18f05c1bbb676940b33f7f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/autobrr/qui/compare/v1.8.0...v1.8.1

Changelog: https://github.com/autobrr/qui/releases/tag/v1.8.1
(cherry picked from commit 16e9d524234eed7fb3a32ea0a18d6a7cc8eb88cc)
---
 pkgs/by-name/qu/qui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 434a2b2bea37..cb5764d17f34 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -11,12 +11,12 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "qui";
-  version = "1.8.0";
+  version = "1.8.1";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bUN2pP38NerNrNVeRAJ4xoAR0BECovjxoOY3k7ILu/o=";
+    hash = "sha256-1cIKbP+c2Tqs4uoBWvfAQGDBLqmXh17rFZDuGRYWrYA=";
   };
 
   qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
