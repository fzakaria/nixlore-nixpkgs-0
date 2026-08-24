From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrgb: 1.0rc3 -> 1.0rc3.1
Date: Mon, 24 Aug 2026 03:25:08 +0000
Message-ID: <555930.patch.42db952deaa0@nixpkgs.nixlore.dev>
In-Reply-To: <555930@nixpkgs.nixlore.dev>
References: <555930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555930/commits/42db952deaa0963e6edba19ce7d3040614bd70f4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/OpenRGB/OpenRGB/compare/release_candidate_1.0rc3...1.0rc3.1

Changelog: https://codeberg.org/OpenRGB/OpenRGB/releases/tag/release_candidate_1.0rc3.1
---
 pkgs/by-name/op/openrgb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 4e0fe4002e6a..c77439aeec2a 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openrgb";
-  version = "1.0rc3";
+  version = "1.0rc3.1";
 
   src = fetchFromCodeberg {
     owner = "OpenRGB";
     repo = "OpenRGB";
     tag = "release_candidate_${finalAttrs.version}";
-    hash = "sha256-x7B3Ht9+JM+w/3qL5Ku08r05BBLrbuO5JBqP4fnJ0nc=";
+    hash = "sha256-0HMF/Un78NqLyLUBAV3BKZKWGVxIH/a7ujC6P2wd1dA=";
   };
 
   patches = [
