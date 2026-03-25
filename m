From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrizer: 0.4 -> 0.5
Date: Wed, 25 Mar 2026 20:29:50 +0000
Message-ID: <503497.patch.2938c54e21f8@nixpkgs.nixlore.dev>
In-Reply-To: <503497@nixpkgs.nixlore.dev>
References: <503497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503497/commits/2938c54e21f89a824f8626bd3f9489ebd0d6960c
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrizer/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index 4b4efe3b6afd..948e6f5aed71 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -21,25 +21,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xrizer";
-  version = "0.4";
+  version = "0.5";
 
   src = fetchFromGitHub {
     owner = "Supreeeme";
     repo = "xrizer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IRhLWlGHywp0kZe5aGmMHAF1zZwva3sGg68eG1E2K9A=";
+    hash = "sha256-y/K+eXECUi9wGol0IUuIUI9hqhEN8GHaOO5i1xMFNQo=";
   };
 
-  patches = [
-    # https://github.com/Supreeeme/xrizer/pull/262
-    (fetchpatch2 {
-      name = "xrizer-fix-aarch64.patch";
-      url = "https://github.com/Supreeeme/xrizer/commit/70ea6f616cd7608462cdf2f5bf76a85acf23fe33.patch?full_index=1";
-      hash = "sha256-Bwu/GjsaoS1VqpXmijBuZcJFUf6kRYWYWpGxm40AWyc=";
-    })
-  ];
-
-  cargoHash = "sha256-orfK5pwWv91hA7Ra3Kk+isFTR+qMHSZ0EYZTVbf0fO0=";
+  cargoHash = "sha256-btGPIujawY5NPmx7hGBxW5ZYi2RvboyQpfw6fA3c3jE=";
 
   nativeBuildInputs = [
     pkg-config
