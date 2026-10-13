From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-proxy: 0.1.4 -> 0.1.5
Date: Tue, 13 Oct 2026 16:56:03 +0000
Message-ID: <573675.patch.ea46bfac0f11@nixpkgs.nixlore.dev>
In-Reply-To: <573675@nixpkgs.nixlore.dev>
References: <573675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573675/commits/ea46bfac0f11eb87f89b45d8d154781c7d77f661
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wl-proxy/package.nix b/pkgs/by-name/wl/wl-proxy/package.nix
index 0a388d53506e..9df2c83fd00d 100644
--- a/pkgs/by-name/wl/wl-proxy/package.nix
+++ b/pkgs/by-name/wl/wl-proxy/package.nix
@@ -24,16 +24,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wl-proxy";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "mahkoh";
     repo = "wl-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WcJDOXpBPU8EIPMca96Yl9CUmMh7juRfkEjftVpQdRo=";
+    hash = "sha256-FZTPoYKvTq1Yz/HE6TGUFDnqXLX2px/fyY28QHUOPqA=";
   };
 
-  cargoHash = "sha256-nGzobdVDz+bhev1PrvopMIDTdHuHu1RAVegc/xglnGU=";
+  cargoHash = "sha256-mdJmlbtWwnf1OETZi9XqPfdYmMg2bjFC7MVK1A6/FQ4=";
 
   cargoBuildFlags = cargoFlags;
 
