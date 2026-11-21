From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgpu-utils: 29.0.1 -> 30.0.2
Date: Sat, 21 Nov 2026 22:00:27 +0000
Message-ID: <591496.patch.a215e86e203c@nixpkgs.nixlore.dev>
In-Reply-To: <591496@nixpkgs.nixlore.dev>
References: <591496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591496/commits/a215e86e203c75b64c082613240751ec13f6370c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wgpu-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wg/wgpu-utils/package.nix b/pkgs/by-name/wg/wgpu-utils/package.nix
index 51373e3a5009..50c131fa40c1 100644
--- a/pkgs/by-name/wg/wgpu-utils/package.nix
+++ b/pkgs/by-name/wg/wgpu-utils/package.nix
@@ -12,19 +12,19 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wgpu-utils";
-  version = "29.0.1";
+  version = "30.0.2";
 
   src = fetchFromGitHub {
     owner = "gfx-rs";
     repo = "wgpu";
     tag = "wgpu-v${finalAttrs.version}";
-    hash = "sha256-BLw1HnB0DghtWAe8jo6GPO54U3qNNO4yprArme1CdeE=";
+    hash = "sha256-lFC9KoIPDdMEn8NbnEgv5B+BvWEGGi5osOdKS5Sjugo=";
   };
 
   # cargo-auditable fails on wgpu's dep:-based feature wiring.
   auditable = false;
 
-  cargoHash = "sha256-QMH5GHjOHbzYdFUQxJ6aEQ+rX6Okl1HYog0hMh6bc8w=";
+  cargoHash = "sha256-+P1UdDVdZVktPi0EBZdmiXiW/swhWgeiV3RCyQ0F684=";
 
   nativeBuildInputs = [
     pkg-config
