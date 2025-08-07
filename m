From: "Jaakko Paju" <36770267+JPaju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-completion-language-server: 0-unstable-2025-01-31 -> 0-unstable-2025-07-29
Date: Thu, 07 Aug 2025 11:54:39 +0000
Message-ID: <431724.patch.e31f105463f5@nixpkgs.nixlore.dev>
In-Reply-To: <431724@nixpkgs.nixlore.dev>
References: <431724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431724/commits/e31f105463f586b97bfd716438ab4a48fa999b9d
X-GitHub-Login: jpaju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/simple-completion-language-server/package.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/simple-completion-language-server/package.nix b/pkgs/by-name/si/simple-completion-language-server/package.nix
index d3f8a795395c..763d3b4689e9 100644
--- a/pkgs/by-name/si/simple-completion-language-server/package.nix
+++ b/pkgs/by-name/si/simple-completion-language-server/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "simple-completion-language-server";
-  version = "0-unstable-2025-01-31";
+  version = "0-unstable-2025-07-29";
 
   src = fetchFromGitHub {
     owner = "estin";
     repo = "simple-completion-language-server";
-    rev = "f6ab8e8374d046e5c6ff36cc9804dfc708b56c02";
-    hash = "sha256-ot2h85cn2ID7GAOSJvIeKcC3uUYzS3TWQ4Ql6MzPG50=";
+    rev = "cc57b08ebc68805266beacb512a453e16f86bf17";
+    hash = "sha256-TiVzgwsP1KZxTxW71eQyp1bkDnyTaMJdBYmkdvl1RX0=";
   };
 
-  cargoHash = "sha256-L0Xa+B5hMkVKdOD0YAyGErbgAY68CHzzeP0CLew0BMs=";
+  cargoHash = "sha256-M+kjdT9X69kdZcBHC2ChR7WGgxtcUaU8woE2bqhu8IM=";
 
   buildFeatures = lib.optional withCitation [ "citation" ];
 
