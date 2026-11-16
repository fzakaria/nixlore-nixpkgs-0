From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidraw: 1.6.7 -> 1.7.0
Date: Mon, 16 Nov 2026 07:03:55 +0000
Message-ID: <588919.patch.6c99d1be02cb@nixpkgs.nixlore.dev>
In-Reply-To: <588919@nixpkgs.nixlore.dev>
References: <588919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588919/commits/6c99d1be02cbedbc9783fd881c17b62aa9fa2fb0
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/CyberTimon/RapidRAW/releases#release-v1.6.9 and https://github.com/CyberTimon/RapidRAW/releases#release-v1.7.0
---
 pkgs/by-name/ra/rapidraw/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 3cdf0016c1d0..63e45dff6b44 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -46,16 +46,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.6.7";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VLIXy6phMtz/DJ+PiyeCgJ3yS7t6M8E95RrRQXuWz08=";
+    hash = "sha256-VysHU8f67u+eDBDUet4iK2t++MWhZAxrKI6o3x6HjL4=";
   };
 
-  cargoHash = "sha256-xJTOk1rLj5lA4oIauS9wf009tlx9CVUnsj8YJKn8aqU=";
+  cargoHash = "sha256-ZwiVvHEFzpqJ/NfTrhAZn8KEkrfYWFlT71ThQWPL+xk=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
@@ -128,6 +128,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   tauriBuildFlags = [
+    "--no-sign"
     "--features"
     "tethering"
   ];
