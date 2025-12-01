From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: 1.8.0 -> 1.8.1
Date: Mon, 01 Dec 2025 18:31:35 +0000
Message-ID: <466901.patch.16e9d524234e@nixpkgs.nixlore.dev>
In-Reply-To: <466901@nixpkgs.nixlore.dev>
References: <466901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466901/commits/16e9d524234eed7fb3a32ea0a18d6a7cc8eb88cc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/autobrr/qui/compare/v1.8.0...v1.8.1

Changelog: https://github.com/autobrr/qui/releases/tag/v1.8.1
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
