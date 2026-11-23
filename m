From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rescrobbled: 0.10.0 -> 0.10.1
Date: Mon, 23 Nov 2026 00:43:24 +0000
Message-ID: <591921.patch.f5b2b4b6d84a@nixpkgs.nixlore.dev>
In-Reply-To: <591921@nixpkgs.nixlore.dev>
References: <591921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591921/commits/f5b2b4b6d84afee307989815d4f54554548adc57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rescrobbled/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rescrobbled/package.nix b/pkgs/by-name/re/rescrobbled/package.nix
index 08a70e8342a9..bc2b84e67ada 100644
--- a/pkgs/by-name/re/rescrobbled/package.nix
+++ b/pkgs/by-name/re/rescrobbled/package.nix
@@ -11,16 +11,16 @@
 rustPlatform.buildRustPackage (finalAttrs: {
 
   pname = "rescrobbled";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "InputUsername";
     repo = "rescrobbled";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-q8zxv4fSk+rUG4zQkZFNgkqSU3+FqgTzJzzjeSHy3Io=";
+    hash = "sha256-ODY6vCiVHcG7NoonjDenxqYyKEHNtfG/Wlo6V510HUg=";
   };
 
-  cargoHash = "sha256-pWdA48WqcNd9/daZE7gyoGTkH01i3MBv1SMGdfE2ZS0=";
+  cargoHash = "sha256-7esifoW6J3JF433DZeXB14l8kyKNRdMlcmPKBRYn3hA=";
 
   nativeBuildInputs = [ pkg-config ];
 
