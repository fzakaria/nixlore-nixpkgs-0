From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upki: 1.0.1 -> 1.0.2
Date: Wed, 11 Nov 2026 19:16:54 +0000
Message-ID: <586869.patch.108a72e52887@nixpkgs.nixlore.dev>
In-Reply-To: <586869@nixpkgs.nixlore.dev>
References: <586869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586869/commits/108a72e52887f6765246260b5bf7adff3c822623
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates upki from 1.0.1 to 1.0.2, the latest available release.

Note: upki-openssl remains at version 1.0.1 upstream in the v1.0.2
release, so the pkg-config test reports an informational version
mismatch against the overall 1.0.2 derivation. This is expected, and the
test passes.
---
 pkgs/by-name/up/upki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
index d240a1d42956..2af9b14cabfc 100644
--- a/pkgs/by-name/up/upki/package.nix
+++ b/pkgs/by-name/up/upki/package.nix
@@ -18,17 +18,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "upki";
-  version = "1.0.1";
+  version = "1.0.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustls";
     repo = "upki";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rEGFhMWnFOBSaWpEY9/HJGxJK7OSAb+yPNWuNgTJ768=";
+    hash = "sha256-H21Z9gYBe6FzsOsNrNNZ+CZu1FImD0SdeQ79S1FUm4E=";
   };
 
-  cargoHash = "sha256-5eecMFTVq1scGAw9DEXEYz/89Qe9dVBymyJmKgYfoqg=";
+  cargoHash = "sha256-MfrWIY9Ne6HN85zJK4wN9xC8g2iPYlX5uy83ihdcpLI=";
 
   cargoBuildFlags = [
     "--package=upki-cli"
