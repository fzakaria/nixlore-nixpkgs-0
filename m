From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-openpgp-card: 0.1.2 -> 0.1.3
Date: Fri, 13 Nov 2026 00:57:18 +0000
Message-ID: <587451.patch.9d4b759e90c5@nixpkgs.nixlore.dev>
In-Reply-To: <587451@nixpkgs.nixlore.dev>
References: <587451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587451/commits/9d4b759e90c5944af15db4e6495e12a20b60e797
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
