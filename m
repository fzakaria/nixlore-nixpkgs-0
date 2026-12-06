From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-commander-rs: 0.13.0 -> 0.14.0
Date: Sun, 06 Dec 2026 05:03:51 +0000
Message-ID: <598205.patch.c5bbfc0e6cf3@nixpkgs.nixlore.dev>
In-Reply-To: <598205@nixpkgs.nixlore.dev>
References: <598205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598205/commits/c5bbfc0e6cf37006e26123d348393442a80a03f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-commander-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-commander-rs/package.nix b/pkgs/by-name/ma/matrix-commander-rs/package.nix
index bbf818e5e963..2d4b8ca51ccc 100644
--- a/pkgs/by-name/ma/matrix-commander-rs/package.nix
+++ b/pkgs/by-name/ma/matrix-commander-rs/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-commander-rs";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "8go";
     repo = "matrix-commander-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bdfdnMhV1O13iDL8WwL4pX8y6DTfHdBULaXdvcYObYk=";
+    hash = "sha256-hxEI/fQMuqLf5vnUxicah0opqsUo/a7zFKlEu1mbRLM=";
   };
 
-  cargoHash = "sha256-jsPrjoAovyGeXe+ZFs2iIHC6Bs1hZv0hTFNPvvSwoqQ=";
+  cargoHash = "sha256-1yreeG1KxQFvjDNCD32KnvA8f3zsGdoK3FtZtweu7qQ=";
 
   __structuredAttrs = true;
 
