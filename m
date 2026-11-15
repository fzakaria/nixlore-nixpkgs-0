From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dysk: 3.8.1 -> 3.8.2
Date: Sun, 15 Nov 2026 09:48:39 +0000
Message-ID: <588524.patch.15d4eb99ec6c@nixpkgs.nixlore.dev>
In-Reply-To: <588524@nixpkgs.nixlore.dev>
References: <588524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588524/commits/15d4eb99ec6c739581535068eecde064f3b187e4
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63779158293e7227c5cf31b451dec414643c4e65)
---
 pkgs/by-name/dy/dysk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
index 37959532f1f9..0f3b0016fa9d 100644
--- a/pkgs/by-name/dy/dysk/package.nix
+++ b/pkgs/by-name/dy/dysk/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dysk";
-  version = "3.8.1";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = "dysk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U39Z4C+o4YlIys3RyS0GiKztkE0bhgFpyHvfG2WmuxQ=";
+    hash = "sha256-UCfKlG2k2C6VTDq8LDzw+vgmfyiyP2gPME9lVb9tOHs=";
   };
 
-  cargoHash = "sha256-5fCKEQVA/W72ssLDf1JgF07wpTv9xqkw4VlUoIj6lYs=";
+  cargoHash = "sha256-uYlbbjVFmrXOzLbmBLzgiE16A4sy6yTscvDjVfCFYC0=";
 
   nativeBuildInputs = [
     installShellFiles
