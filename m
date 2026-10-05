From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bolero: 0.13.4 -> 0.13.5
Date: Mon, 05 Oct 2026 02:01:39 +0000
Message-ID: <570351.patch.70f9fa1cc268@nixpkgs.nixlore.dev>
In-Reply-To: <570351@nixpkgs.nixlore.dev>
References: <570351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570351/commits/70f9fa1cc2684b847f45e6918e42ca8cd402e6aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bolero/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bolero/package.nix b/pkgs/by-name/ca/cargo-bolero/package.nix
index 1c51065e51ad..b11a16eba81b 100644
--- a/pkgs/by-name/ca/cargo-bolero/package.nix
+++ b/pkgs/by-name/ca/cargo-bolero/package.nix
@@ -10,14 +10,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-bolero";
-  version = "0.13.4";
+  version = "0.13.5";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-lfBpHaY2UCBMg45S4IW8fcpkGkKJoT4qqR2yq5KiXuE=";
+    hash = "sha256-UHbGriOOLyZtsfuuYrgd0W3hdz+feScAt7k4ahrZYRA=";
   };
 
-  cargoHash = "sha256-2URFqLg2aQF7MOpwG6fEPBXyBsLENWpdiXgxW/DJxQE=";
+  cargoHash = "sha256-h6MyYHxPH5IVUWqIPYUcNxcqxtNy5fxM5J1AdrO8Vis=";
 
   buildInputs = [
     libbfd
