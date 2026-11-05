From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollaya: 0.17.0 -> 0.18.0
Date: Thu, 05 Nov 2026 07:40:05 +0000
Message-ID: <583501.patch.16e6721eb38e@nixpkgs.nixlore.dev>
In-Reply-To: <583501@nixpkgs.nixlore.dev>
References: <583501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583501/commits/16e6721eb38e6f1514f2528c6ab98c15d2734d00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollaya/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ol/ollaya/package.nix b/pkgs/by-name/ol/ollaya/package.nix
index 4bbf6df39b4d..420e73dd40e3 100644
--- a/pkgs/by-name/ol/ollaya/package.nix
+++ b/pkgs/by-name/ol/ollaya/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ollaya";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "ollaya-dev";
     repo = "ollaya";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BemzvBFi6c4Y7xhG9u62vga4yYYjW9O5ZQhEH+QHKtM=";
+    hash = "sha256-6Prp7V8I4QSipmTDufawUQeWg98Gy3MWfYfX+X0OhJU=";
   };
 
-  cargoHash = "sha256-x7X9wPnrrg65v0fgEtOsfOFvPIhOYgTj9L+fj3K5FM4=";
+  cargoHash = "sha256-6NMXfwsWg3mo8TH+9fgEhgKbu22/3QbaGjiMBQYZlxE=";
 
   buildInputs = [ onnxruntime ];
 
