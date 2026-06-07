From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-olde: 0.2.3 -> 0.3.0
Date: Sun, 07 Jun 2026 23:07:54 +0000
Message-ID: <529309.patch.d4eff2a925b5@nixpkgs.nixlore.dev>
In-Reply-To: <529309@nixpkgs.nixlore.dev>
References: <529309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529309/commits/d4eff2a925b5a7bab905d4ebfc0a1d13f9d3b861
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-olde/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-olde/package.nix b/pkgs/by-name/ni/nix-olde/package.nix
index 4f206e138da4..8f078a4faff0 100644
--- a/pkgs/by-name/ni/nix-olde/package.nix
+++ b/pkgs/by-name/ni/nix-olde/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-olde";
-  version = "0.2.3";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "trofi";
     repo = "nix-olde";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q5M9/tW5Kz4ILm0MKhx540iPrFaH5Y5gQawZ13l2hg0=";
+    hash = "sha256-zpKcEUSqfkfBgDaz/2wIajCAzPOrBP6aPnMA6v1wnb8=";
   };
 
-  cargoHash = "sha256-jCaDTLF3U3Ov1EBsoz27UlA2KYXnDTD9GRcj0isueNQ=";
+  cargoHash = "sha256-HbcgCrRjQ49Ekwl6MoWk6h6iYqKtNzEx/gtp9ktP1Y8=";
 
   meta = {
     description = "Show details about outdated packages in your NixOS system";
