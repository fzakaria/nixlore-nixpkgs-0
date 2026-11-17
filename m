From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biome: 2.6.5 -> 2.6.8
Date: Tue, 17 Nov 2026 12:13:32 +0000
Message-ID: <589489.patch.6f22c3c2c5d7@nixpkgs.nixlore.dev>
In-Reply-To: <589489@nixpkgs.nixlore.dev>
References: <589489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589489/commits/6f22c3c2c5d7d07181e95fa91b8e0f0e6b87e392
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biome/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
index f5d31e8546c4..4bb477b1baa8 100644
--- a/pkgs/by-name/bi/biome/package.nix
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "biome";
-  version = "2.6.5";
+  version = "2.6.8";
 
   src = fetchFromGitHub {
     owner = "biomejs";
     repo = "biome";
     rev = "@biomejs/biome@${finalAttrs.version}";
-    hash = "sha256-ogWvhY1SRYIu1llSGWtuGSVKDG6Vhs6YmLO6aembjvw=";
+    hash = "sha256-wOtxBdpCLOGZtGjgLU/FgvMzRCUAlb1B0juM6JIXGOE=";
   };
 
-  cargoHash = "sha256-8d9he9/GMsGvoZnTexpMzsuEczgwOVB/3OmvU8Pq+Us=";
+  cargoHash = "sha256-yZgUJAPbBvCcfzqbSXnBRj0fG1rDV0ZeXR1t+eBQ9Is=";
 
   nativeBuildInputs = [ pkg-config ];
 
