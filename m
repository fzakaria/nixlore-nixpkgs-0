From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.1.28 -> 0.1.29
Date: Tue, 13 Oct 2026 03:14:37 +0000
Message-ID: <573467.patch.3e2eb2cc64b7@nixpkgs.nixlore.dev>
In-Reply-To: <573467@nixpkgs.nixlore.dev>
References: <573467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573467/commits/3e2eb2cc64b7852c9473220a923d6dfc5f65c34d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index 3de5e88b3031..bc6a09a0088a 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -16,7 +16,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.1.28";
+  version = "0.1.29";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zxKZ0dGfg+4iEsxU+TVc7gvua/hSGNwnOpzr4EBQ1GM=";
+    hash = "sha256-3I7dqZXUt9EL9N0omKDezwthFlZ2uWcDk50SpEgR+rY=";
   };
 
-  cargoHash = "sha256-poK4PCR8GgcNDEl4MNYc1B7kLGPI3Zg9LYjLrqEQyvM=";
+  cargoHash = "sha256-bgBV8EF5S4E3GjIQy/8KCbKrE1l3V5+ZVR7TFqgo+H8=";
 
   nativeBuildInputs = [
     cmake
