From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalable-cli: 1.0.0 -> 1.1.0
Date: Thu, 24 Sep 2026 09:31:36 +0000
Message-ID: <566453.patch.f10845596c37@nixpkgs.nixlore.dev>
In-Reply-To: <566453@nixpkgs.nixlore.dev>
References: <566453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566453/commits/f10845596c378d29e56cabdc67bed5b40fd20473
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalable-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
index e70520eec032..7a2018c9b8d9 100644
--- a/pkgs/by-name/sc/scalable-cli/package.nix
+++ b/pkgs/by-name/sc/scalable-cli/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scalable-cli";
-  version = "1.0.0";
+  version = "1.1.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ScalableCapital";
     repo = "scalable-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-37ofxUflOgQfcFh5t1i+6FnrWtsRHUxafYYQbcAYgBQ=";
+    hash = "sha256-CFMA17VarZwyPDZmTWj3RWtGpIFEGtJzW8ez5D7jjR0=";
   };
 
-  cargoHash = "sha256-P3CI304NP6T8Z5dI0A4KmeglezvGoiw7EL+oqXJi9UA=";
+  cargoHash = "sha256-O8ojroRxbR2rJUIcoyzol1UK0HUPjS6+3k1GDlIQxxs=";
 
   buildFeatures = [ "channel-prod" ];
 
