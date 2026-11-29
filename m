From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biome: 2.6.8 -> 2.6.10
Date: Sun, 29 Nov 2026 03:59:44 +0000
Message-ID: <594874.patch.4be7fdf76368@nixpkgs.nixlore.dev>
In-Reply-To: <594874@nixpkgs.nixlore.dev>
References: <594874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594874/commits/4be7fdf76368719ecb0d8ccbf7ab663601a42f1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
index 6aaea6cd3b22..baaf36a1e736 100644
--- a/pkgs/by-name/bi/biome/package.nix
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "biome";
-  version = "2.6.8";
+  version = "2.6.10";
 
   src = fetchFromGitHub {
     owner = "biomejs";
     repo = "biome";
     rev = "@biomejs/biome@${finalAttrs.version}";
-    hash = "sha256-wOtxBdpCLOGZtGjgLU/FgvMzRCUAlb1B0juM6JIXGOE=";
+    hash = "sha256-hajnTLEdfgmaha+Ack8C/CWXTiQAj3ySSo+2GBtMxNE=";
   };
 
-  cargoHash = "sha256-yZgUJAPbBvCcfzqbSXnBRj0fG1rDV0ZeXR1t+eBQ9Is=";
+  cargoHash = "sha256-IsjI5M9dsD38YaoYwOXz72Ytvg3co0TlPkhoalwDyHk=";
 
   nativeBuildInputs = [ pkg-config ];
 
