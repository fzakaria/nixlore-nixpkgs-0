From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: 2.1.0 -> 2.1.1
Date: Tue, 12 May 2026 19:33:11 +0000
Message-ID: <519524.patch.a2b3c5643a84@nixpkgs.nixlore.dev>
In-Reply-To: <519524@nixpkgs.nixlore.dev>
References: <519524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519524/commits/a2b3c5643a84750efa9362c7d9643dc2d4104237
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 8fd35ea86969..99d276e666d3 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "2.1.0";
+  version = "2.1.1";
   devenvNixVersion = "2.34";
   devenvNixRev = "42d4b7de21c15f28c568410f4383fa06a8458a40";
 
@@ -49,11 +49,11 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "cachix";
     repo = "devenv";
-    tag = "v2.1";
-    hash = "sha256-U7rb9FufadyCBLLsxVY6AJfy6TN24+uwaBBh8JVOP8s=";
+    tag = "v2.1.1";
+    hash = "sha256-j+Vh1tQx+JQc6psaykHUX8rFpnHHvJdwHo4bVUswTxg=";
   };
 
-  cargoHash = "sha256-aONHe6r+lvXC45y6QeJ/tnVSHAYhy2IGuGWCrz+KVWc=";
+  cargoHash = "sha256-rfZ4HAEDiEcNceZ0Pge7s7eOMBvqJkc4HB5vzRSCOWU=";
 
   env = {
     RUSTFLAGS = "--cfg tracing_unstable";
