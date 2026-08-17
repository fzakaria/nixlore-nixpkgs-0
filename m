From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypipe: 0.11.0 -> 0.11.3
Date: Mon, 17 Aug 2026 05:34:19 +0000
Message-ID: <553529.patch.c51d499b2c91@nixpkgs.nixlore.dev>
In-Reply-To: <553529@nixpkgs.nixlore.dev>
References: <553529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553529/commits/c51d499b2c91d0aa643f74200dd087f76bbc31e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypipe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waypipe/package.nix b/pkgs/by-name/wa/waypipe/package.nix
index 708042321bf3..4e44cc02b6f7 100644
--- a/pkgs/by-name/wa/waypipe/package.nix
+++ b/pkgs/by-name/wa/waypipe/package.nix
@@ -23,18 +23,18 @@
 }:
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "waypipe";
-  version = "0.11.0";
+  version = "0.11.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mstoeckl";
     repo = "waypipe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tbd/yY90yb2+/ODYVL3SudHaJCGJKatZ9FuGM2uAX+8=";
+    hash = "sha256-PAFqg+4gw9AC9u0QAnxtgC5mNpMTADBpO/PtRgEXa2E=";
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-IUvXHLxrhc2Au57wsE53Q+NL1cZzFcaRG3HDV8s3xWw=";
+    hash = "sha256-1ByTuQ2PenNPgWFHbAUjhGj2WCwlZ9sd5esloSzqfBI=";
   };
 
   strictDeps = true;
