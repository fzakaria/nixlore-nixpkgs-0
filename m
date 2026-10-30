From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-pack: 0.15.0 -> 0.15.1
Date: Fri, 30 Oct 2026 13:20:18 +0000
Message-ID: <580981.patch.7dfa1ab50646@nixpkgs.nixlore.dev>
In-Reply-To: <580981@nixpkgs.nixlore.dev>
References: <580981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580981/commits/7dfa1ab50646c166b4ef7f65ca707337aed4428a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasm-pack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasm-pack/package.nix b/pkgs/by-name/wa/wasm-pack/package.nix
index 625d08c0a16a..1f39887e491a 100644
--- a/pkgs/by-name/wa/wasm-pack/package.nix
+++ b/pkgs/by-name/wa/wasm-pack/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wasm-pack";
-  version = "0.15.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "wasm-bindgen";
     repo = "wasm-pack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+M59AC/dz8WwK9+854QZjSPuikTW+x6Nx2FKnr7qiXs=";
+    hash = "sha256-ixtvG3V/SRwfGiyhlX7L/tCx/GU5EdY36/ticFWRpeM=";
   };
 
-  cargoHash = "sha256-u8LFx2D9LDa9W/ghRWZ9N/vOBr0bAkTdnZt9YaKrD30=";
+  cargoHash = "sha256-XdNmuUXctBqp30Xtei1lrw6M6wL5hcN2XAmTMJGo6AE=";
 
   nativeBuildInputs = [
     cmake
