From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-about: 0.9.0 -> 0.9.2
Date: Tue, 25 Aug 2026 17:50:31 +0000
Message-ID: <556469.patch.2d3cdccfb215@nixpkgs.nixlore.dev>
In-Reply-To: <556469@nixpkgs.nixlore.dev>
References: <556469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556469/commits/2d3cdccfb21518d9cd2cfe4b3f49a08d2fd8e38a
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-about/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-about/package.nix b/pkgs/by-name/ca/cargo-about/package.nix
index 5daab0b546bd..7a1b04cf78e4 100644
--- a/pkgs/by-name/ca/cargo-about/package.nix
+++ b/pkgs/by-name/ca/cargo-about/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-about";
-  version = "0.9.0";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "EmbarkStudios";
     repo = "cargo-about";
     tag = finalAttrs.version;
-    hash = "sha256-0iY/kZmPYoMAQVU+Z/GWom7IgllYwUM34A80dgFYnXs=";
+    hash = "sha256-WtFiY9SsUw063d7+WuPaVdmsOSInd/ElPemY8/oZ1nM=";
   };
 
-  cargoHash = "sha256-Hp2PRwPpSUKdExOvF2szb8W5+juPv2HfK7cPBm1rm5Q=";
+  cargoHash = "sha256-wd7c8daUHqnmp830KwiGoTwMcwAbhyl3ZP6Psi092kg=";
 
   buildFeatures = [ "cli" ];
 
