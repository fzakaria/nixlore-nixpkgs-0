From: "Zhaith Izaliel" <zhaith.izaliel@ethereal-edelweiss.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-niri: 2.3.2 -> 2.3.3
Date: Tue, 17 Nov 2026 04:22:12 +0000
Message-ID: <589314.patch.069e7ce37ae9@nixpkgs.nixlore.dev>
In-Reply-To: <589314@nixpkgs.nixlore.dev>
References: <589314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589314/commits/069e7ce37ae940d39fa99f0014e0d4dad2dc3286
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-niri/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ii/iio-niri/package.nix b/pkgs/by-name/ii/iio-niri/package.nix
index d77529c95f72..709aab7b064d 100644
--- a/pkgs/by-name/ii/iio-niri/package.nix
+++ b/pkgs/by-name/ii/iio-niri/package.nix
@@ -9,13 +9,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iio-niri";
-  version = "2.3.2";
+  version = "2.3.3";
 
   src = fetchFromGitHub {
     owner = "Zhaith-Izaliel";
     repo = "iio-niri";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ljoEzw4to+Sgq/nDLKFrKtK1GjZFwzuItZ0afwd9RE0=";
+    hash = "sha256-pYfdRaFXIXzY+sNsCUTwex7qOb7foF0WQoC1q9JJX9M=";
   };
 
   cargoHash = "sha256-U2vYP0IsJl4KWhQ36wt4XEfuzziHH8a4MBh9HuXQO58=";
