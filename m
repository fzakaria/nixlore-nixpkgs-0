From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollaya: 0.12.1 -> 0.17.0
Date: Sat, 24 Oct 2026 09:57:40 +0000
Message-ID: <578237.patch.e27449418672@nixpkgs.nixlore.dev>
In-Reply-To: <578237@nixpkgs.nixlore.dev>
References: <578237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578237/commits/e27449418672b64425fbd961dc0186f697d817ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollaya/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/ollaya/package.nix b/pkgs/by-name/ol/ollaya/package.nix
index 1f92277bf552..4bbf6df39b4d 100644
--- a/pkgs/by-name/ol/ollaya/package.nix
+++ b/pkgs/by-name/ol/ollaya/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ollaya";
-  version = "0.12.1";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "ollaya-dev";
     repo = "ollaya";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NDESJkL+VAETrKi4PNYKuFQJtaV0Eta7gaqOWdBNmAQ=";
+    hash = "sha256-BemzvBFi6c4Y7xhG9u62vga4yYYjW9O5ZQhEH+QHKtM=";
   };
 
-  cargoHash = "sha256-Xkwj8ATewNtIV7QbMaIYs+fb0xWgrjxCEiGTjPNAo/M=";
+  cargoHash = "sha256-x7X9wPnrrg65v0fgEtOsfOFvPIhOYgTj9L+fj3K5FM4=";
 
   buildInputs = [ onnxruntime ];
 
