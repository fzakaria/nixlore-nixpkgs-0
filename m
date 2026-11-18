From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] umbriel: 0-unstable-2026-11-09 -> 0-unstable-2026-11-18
Date: Wed, 18 Nov 2026 18:03:27 +0000
Message-ID: <590014.patch.70f39ab3b90a@nixpkgs.nixlore.dev>
In-Reply-To: <590014@nixpkgs.nixlore.dev>
References: <590014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590014/commits/70f39ab3b90ab6f3f1e78d849960183723528679
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umbriel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index 3603a6748e90..2cf22e4dde90 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -33,7 +33,7 @@
 }:
 stdenv.mkDerivation {
   pname = "umbriel";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-11-18";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -42,8 +42,8 @@ stdenv.mkDerivation {
     owner = "noctalia-dev";
     repo = "umbriel";
     # No tagged releases yet
-    rev = "0a22bd2431b8d735ffc6dbb47e29b5b1fdcd5b02";
-    hash = "sha256-r2gk56nlrvI1j7ypEoIZiggYsBuK5nxegWbtsQ2oSxI=";
+    rev = "c89f67718ad03a3eff0f01d4830472a2c9bc4a98";
+    hash = "sha256-GoV9PvNINLZoUIHxJU9gCLODPpz+ctij1V414dzYAyc=";
   };
 
   nativeBuildInputs = [
