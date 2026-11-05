From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] base91: 0.3.2 -> 0.3.3
Date: Thu, 05 Nov 2026 12:01:12 +0000
Message-ID: <583594.patch.16e62e738ff1@nixpkgs.nixlore.dev>
In-Reply-To: <583594@nixpkgs.nixlore.dev>
References: <583594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583594/commits/16e62e738ff167bd3a5821d368506bb864b24913
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base91/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
index 0529cdc840e9..3555c542ab4b 100644
--- a/pkgs/by-name/ba/base91/package.nix
+++ b/pkgs/by-name/ba/base91/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "base91";
-  version = "0.3.2";
+  version = "0.3.3";
 
   __structuredAttrs = true;
 
@@ -18,13 +18,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "douzebis";
     repo = "base91";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1v/kvv+IUoYmrs6MrBmnA4UYIRjN4KICW/Q0zaiiGq0=";
+    hash = "sha256-6rZ2eenDxQcAAi6CA8EejVwqQxlqlEsniBwjBRZytDw=";
   };
 
   cargoRoot = "rust";
   buildAndTestSubdir = "rust/base91-cli";
 
-  cargoHash = "sha256-5ubqTQQz0OBZoe3Ql/e1H5S1cL1EhYVabcZ9FkfQzao=";
+  cargoHash = "sha256-ytaZPSdttJaiK9aPPJ/CiFwxWJp61VYoL3e/1K+3dpE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
