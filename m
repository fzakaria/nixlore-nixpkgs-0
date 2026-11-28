From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxus-cli: 0.7.10 -> 0.7.11
Date: Sat, 28 Nov 2026 01:52:19 +0000
Message-ID: <594422.patch.1b6ac62227d2@nixpkgs.nixlore.dev>
In-Reply-To: <594422@nixpkgs.nixlore.dev>
References: <594422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594422/commits/1b6ac62227d2e6542611afd182367f32f7b82617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxus-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index 05d606f21f46..6447b5b70fc5 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -19,15 +19,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dioxus-cli";
-  version = "0.7.10";
+  version = "0.7.11";
 
   src = fetchCrate {
     pname = "dioxus-cli";
     version = finalAttrs.version;
-    hash = "sha256-kPzo5zRSVs46SjiDRKpKxca8kPcWUgqc/LMKQsk0sC8=";
+    hash = "sha256-7Y3scJdxV7k9/CbiNJhfPa3mmx1o1uKbxEzSmx/ayOw=";
   };
 
-  cargoHash = "sha256-cvBVIkIqBjXFifYNpL2DqZpQcBaX/59Xw0ZJKUvUcIs=";
+  cargoHash = "sha256-Paxx5Huj2D43/IHUeMmnk6fIxyGDJLR1uLjj59oBuRw=";
   buildFeatures = [
     "no-downloads"
   ]
