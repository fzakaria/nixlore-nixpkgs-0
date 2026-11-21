From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umbriel: 0-unstable-2026-11-18 -> 0-unstable-2026-12-01
Date: Sat, 21 Nov 2026 21:12:57 +0000
Message-ID: <591479.patch.8f8d4ee8d971@nixpkgs.nixlore.dev>
In-Reply-To: <591479@nixpkgs.nixlore.dev>
References: <591479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591479/commits/8f8d4ee8d97104dff3b1d58e8a06f2dd94aa1741
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umbriel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 2cf22e4dde90..575c1466afcf 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -33,7 +33,7 @@
 }:
 stdenv.mkDerivation {
   pname = "umbriel";
-  version = "0-unstable-2026-11-18";
+  version = "0-unstable-2026-12-01";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,8 +42,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "umbriel";
     # No tagged releases yet
-    rev = "c89f67718ad03a3eff0f01d4830472a2c9bc4a98";
-    hash = "sha256-GoV9PvNINLZoUIHxJU9gCLODPpz+ctij1V414dzYAyc=";
+    rev = "ec129eb511d1d46eee31a63fdc0f9f39c9e35381";
+    hash = "sha256-0so/bKthyEswRKChfflYDKU9L5XnyjxsDoGnFTHDseI=";
   };
 
   nativeBuildInputs = [
