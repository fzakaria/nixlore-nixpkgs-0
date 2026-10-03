From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refinery-cli: 0.9.2 -> 0.10.0
Date: Sat, 03 Oct 2026 02:46:58 +0000
Message-ID: <569648.patch.ba28e72233ef@nixpkgs.nixlore.dev>
In-Reply-To: <569648@nixpkgs.nixlore.dev>
References: <569648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569648/commits/ba28e72233ef85a7d0cc3ce8114edf366791ccf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refinery-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/refinery-cli/package.nix b/pkgs/by-name/re/refinery-cli/package.nix
index 9dd62b761145..58b9abd5b77a 100644
--- a/pkgs/by-name/re/refinery-cli/package.nix
+++ b/pkgs/by-name/re/refinery-cli/package.nix
@@ -8,15 +8,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "refinery-cli";
-  version = "0.9.2";
+  version = "0.10.0";
 
   src = fetchCrate {
     pname = "refinery_cli";
     inherit (finalAttrs) version;
-    hash = "sha256-KBwEefttkIy8+NN16K6qnvOJxEe9DH+oGXuFx2/ziCw=";
+    hash = "sha256-fXCzsTWm6z85XrqailzNfJ6DFLyX2YvESH4K720JSgY=";
   };
 
-  cargoHash = "sha256-PulFXZw/ouaYP7FWWLv7R/hemN4IatXH+2wIBJjd3oc=";
+  cargoHash = "sha256-wi36nJpShKInsZ5LpXJrE00D6V+7YCsfZLBhGIhCN2o=";
 
   nativeBuildInputs = [ pkg-config ];
 
