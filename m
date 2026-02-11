From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-tar: 0-unstable-2026-02-04 -> 0-unstable-2026-02-11
Date: Wed, 11 Feb 2026 21:36:44 +0000
Message-ID: <489549.patch.97a86d060eb2@nixpkgs.nixlore.dev>
In-Reply-To: <489549@nixpkgs.nixlore.dev>
References: <489549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489549/commits/97a86d060eb2a31b020510a66911dbeb11855d34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index 20110032a130..81ac63ea6f9b 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-tar";
-  version = "0-unstable-2026-02-04";
+  version = "0-unstable-2026-02-11";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "tar";
-    rev = "7c563ac2bad0527558dabd82b57a2c72a458a812";
-    hash = "sha256-XYSCqXUxtE07o/elHKUnP6hDzWYP1XIfifU31mQ/z2o=";
+    rev = "9743b70ac8d22454d23d1a0ab05a28581adac5d8";
+    hash = "sha256-hCT4YbqFmWGEEyfypyzy9yD18htRklf/aa3uKYnbs3M=";
   };
 
-  cargoHash = "sha256-4PFGlgkosF3qU9GnyR34tlarYxiG+ek4VERK1ZI/2pg=";
+  cargoHash = "sha256-GGh9TAGopJVjX+546unIto3FTtgOg67MFfiJSPjgaE8=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
