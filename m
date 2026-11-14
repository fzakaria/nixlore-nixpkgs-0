From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-openpgp-card: 0.1.2 -> 0.1.3
Date: Sat, 14 Nov 2026 10:45:37 +0000
Message-ID: <588068.patch.d27897fa56d2@nixpkgs.nixlore.dev>
In-Reply-To: <588068@nixpkgs.nixlore.dev>
References: <588068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588068/commits/d27897fa56d25deb8126167a8e81b3d498c7aa69
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wiktor-k/age-plugin-openpgp-card/compare/v0.1.2...v0.1.3
---
 pkgs/by-name/ag/age-plugin-openpgp-card/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix b/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
index 5c8cfad15f1f..2dc29d497cf1 100644
--- a/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
+++ b/pkgs/by-name/ag/age-plugin-openpgp-card/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "age-plugin-openpgp-card";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "wiktor-k";
     repo = "age-plugin-openpgp-card";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-z1Q1Sg6qcQwhNDI6dCMf4BejZn5K9VzqLCVvkisB//k=";
+    hash = "sha256-JTZs4kJCi3O3QIlqFz7VPbAlqDqRhfs2b/fHKMd5zKg=";
   };
 
-  cargoHash = "sha256-MrtCm41Q/Zs3FZCkdsNX30vFFuxIHNHHz4fbhMXuxD4=";
+  cargoHash = "sha256-pOcjSB+N9u72sfZaAoTNsKQC0lCCX0TWhwN6dLGJ2wk=";
 
   buildInputs = [ pcsclite ];
   nativeBuildInputs = [ pkg-config ];
