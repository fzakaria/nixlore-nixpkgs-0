From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swim: 0.20.0 -> 0.21.0
Date: Thu, 12 Nov 2026 21:43:00 +0000
Message-ID: <587391.patch.cba931b2acc6@nixpkgs.nixlore.dev>
In-Reply-To: <587391@nixpkgs.nixlore.dev>
References: <587391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587391/commits/cba931b2acc6ede819876bd9650b0185595a0500
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/spade-lang/swim/compare/v0.20.0...v0.21.0

Changelog: https://codeberg.org/spade-lang/swim/src/branch/main/CHANGELOG.md
---
 pkgs/by-name/sw/swim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swim/package.nix b/pkgs/by-name/sw/swim/package.nix
index 556bc5476440..3ab497adcaf4 100644
--- a/pkgs/by-name/sw/swim/package.nix
+++ b/pkgs/by-name/sw/swim/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "swim";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromCodeberg {
     owner = "spade-lang";
     repo = "swim";
     rev = "v${version}";
-    hash = "sha256-pd/ej6WCS36gHlzkHM+pSyV2e87jIAk/kR8OU+nmrDk=";
+    hash = "sha256-JwD3cehXXgLMDgu0b8kiKK/Gf25bEUyP6KSLjKLzOgA=";
   };
 
-  cargoHash = "sha256-7yQytwWDmb58aQzVb4EJZ1e7212qfaPXUhvO6fzbg/M=";
+  cargoHash = "sha256-IxEdK1bnoFXZYnTxmGI71h0WyrZ+Bu7twkUVLO7mIUo=";
 
   nativeBuildInputs = [ pkg-config ];
 
