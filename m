From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdt: 1.27.1612021-unstable-2026-01-05 -> 1.27.1612021-unstable-2026-01-12
Date: Wed, 14 Jan 2026 03:28:31 +0000
Message-ID: <479922.patch.33923b86da83@nixpkgs.nixlore.dev>
In-Reply-To: <479922@nixpkgs.nixlore.dev>
References: <479922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479922/commits/33923b86da83c6132c162691707a094dc60ced5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wd/wdt/package.nix b/pkgs/by-name/wd/wdt/package.nix
index 920af5280348..3f07dc405180 100644
--- a/pkgs/by-name/wd/wdt/package.nix
+++ b/pkgs/by-name/wd/wdt/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "wdt";
-  version = "1.27.1612021-unstable-2026-01-05";
+  version = "1.27.1612021-unstable-2026-01-12";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "wdt";
-    rev = "a09a9bb72a55789ca686d7242b1095f27e820da7";
-    sha256 = "sha256-6mJ4qC+ggghJX+MTVIqEQK0Gm7Fgp49i9OT8xAJfsr8=";
+    rev = "024eafc69a7aa764a08162be842a89a98459e61a";
+    sha256 = "sha256-v0LCik5XgmUSPnBduKxhfCYy4rAalId5skEC8u3Jzq8=";
   };
 
   nativeBuildInputs = [ cmake ];
