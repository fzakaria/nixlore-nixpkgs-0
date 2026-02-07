From: "niri81" <38499069+niri81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diesel-cli-ext: 0.3.13 -> 0.3.17
Date: Sat, 07 Feb 2026 15:06:25 +0000
Message-ID: <487982.patch.6be684b80e0d@nixpkgs.nixlore.dev>
In-Reply-To: <487982@nixpkgs.nixlore.dev>
References: <487982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487982/commits/6be684b80e0db0ae3d75b3d4599fa216f94d7664
X-GitHub-Login: niri81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-cli-ext/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diesel-cli-ext/package.nix b/pkgs/by-name/di/diesel-cli-ext/package.nix
index 6d5baba43be4..9ecc369d147f 100644
--- a/pkgs/by-name/di/diesel-cli-ext/package.nix
+++ b/pkgs/by-name/di/diesel-cli-ext/package.nix
@@ -6,15 +6,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diesel-cli-ext";
-  version = "0.3.13";
+  version = "0.3.17";
 
   src = fetchCrate {
     pname = "diesel_cli_ext";
     inherit (finalAttrs) version;
-    hash = "sha256-5AIzMxEcxL/vYWx3D/meA///Zo+1210HUMEE4dFBhkc=";
+    hash = "sha256-RkRnkr0xwe1ruQwGa1105CIgQl0cbRCvsJrCW/pWXDE=";
   };
 
-  cargoHash = "sha256-AvoyJPh59fZPDcOtIZ4UFUgW83szBC3HOOlkxA3VFgE=";
+  cargoHash = "sha256-l1nptYgDlMXmyhH3OC8D5ViuOG+ePSkxNOtcwuXBQIM=";
 
   meta = {
     description = "Provides different tools for projects using the diesel_cli";
