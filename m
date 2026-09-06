From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrefly: 1.3.0-dev.1 -> 1.3.0-dev.4
Date: Sun, 06 Sep 2026 04:42:07 +0000
Message-ID: <560417.patch.824afaee4e7b@nixpkgs.nixlore.dev>
In-Reply-To: <560417@nixpkgs.nixlore.dev>
References: <560417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560417/commits/824afaee4e7b21da22e2eeadbbb3a7903476b06c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyrefly/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
index 417171c0fe83..2b6a0d27438d 100644
--- a/pkgs/by-name/py/pyrefly/package.nix
+++ b/pkgs/by-name/py/pyrefly/package.nix
@@ -10,18 +10,18 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pyrefly";
-  version = "1.3.0-dev.1";
+  version = "1.3.0-dev.4";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "pyrefly";
     tag = finalAttrs.version;
-    hash = "sha256-Yy++t4Dt9EqCIKWb9UUokJplc6bJe0zeZ0DjDTbPRKU=";
+    hash = "sha256-f7GAfeh4vdLCSBvM4nw6ssvUZryrbdxkQKFyJSevDVI=";
   };
 
   buildAndTestSubdir = "pyrefly";
 
-  cargoHash = "sha256-uccN2djXZPkWqbRGW/ssv7Usl85YPD4sgolOgXcqu/A=";
+  cargoHash = "sha256-K9b3Zh/8LNhkpmRe1csAvtcceF6GXRlwYKd8tlF8y9M=";
 
   buildInputs = [ rust-jemalloc-sys ];
 
