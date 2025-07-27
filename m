From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jikken: 0.8.2 -> 0.8.3-develop
Date: Sun, 27 Jul 2025 15:36:24 +0000
Message-ID: <428867.patch.bd21f11195d1@nixpkgs.nixlore.dev>
In-Reply-To: <428867@nixpkgs.nixlore.dev>
References: <428867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428867/commits/bd21f11195d1861d0d1d41ad5d2ae3b6de3c5476
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jikken/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ji/jikken/package.nix b/pkgs/by-name/ji/jikken/package.nix
index 5c8c0723d45a..48cf49c4e71b 100644
--- a/pkgs/by-name/ji/jikken/package.nix
+++ b/pkgs/by-name/ji/jikken/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "jikken";
-  version = "0.8.2";
+  version = "0.8.3-develop";
 
   src = fetchFromGitHub {
     owner = "jikkenio";
     repo = "jikken";
     rev = "v${version}";
-    hash = "sha256-8A9b9Ms/unv+qQRd5jiTV/6SJa6ZYLsE0fK97ohacPI=";
+    hash = "sha256-A3z7PfP0OpPbY0UJnqYDpRhh/wY1tM7wmI4Y6FRDSa4=";
   };
 
-  cargoHash = "sha256-nwFTKol5phXFuDzAcnPoFq8UrrqMDE6NuitpXE5qJwU=";
+  cargoHash = "sha256-XT2jmBuDySjYZJKU4vloghOsCa2kTfjPHX73VGHYSto=";
 
   nativeBuildInputs = [ pkg-config ];
 
