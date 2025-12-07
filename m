From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2025-11-28 -> 0-unstable-2025-12-06
Date: Sun, 07 Dec 2025 18:17:06 +0000
Message-ID: <468745.patch.4aacb8d1ce72@nixpkgs.nixlore.dev>
In-Reply-To: <468745@nixpkgs.nixlore.dev>
References: <468745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468745/commits/4aacb8d1ce726e7a54a0213d36d65eb6075adc1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index cc5f52565a58..ab9d4dbe7138 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2025-11-28";
+  version = "0-unstable-2025-12-06";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "ea6a3dc055cfcac80fecf12264b01d62bfd7a094";
-    hash = "sha256-gn46RcWqXor7yyMhG/TH3DwzTAko/5kST65iZ32vqgg=";
+    rev = "1d138eaa29bc189e6b4f04b87fe278b6afe7e62f";
+    hash = "sha256-CNVKfWvlRzKPm3WSFxT7te5gd5TfErApseUfrqcwUQU=";
     fetchSubmodules = false;
   };
 
