From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fs-watcher-lsp: 0.1.0 -> 0.2.0
Date: Sat, 05 Dec 2026 18:04:02 +0000
Message-ID: <598050.patch.b4bf2e503f02@nixpkgs.nixlore.dev>
In-Reply-To: <598050@nixpkgs.nixlore.dev>
References: <598050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598050/commits/b4bf2e503f02916ebcdbebaf6605c10236f45e6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fs-watcher-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fs-watcher-lsp/package.nix b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
index fee31476a362..ce93740e9e95 100644
--- a/pkgs/by-name/fs/fs-watcher-lsp/package.nix
+++ b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
@@ -8,17 +8,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fs-watcher-lsp";
-  version = "0.1.0";
+  version = "0.2.0";
 
   __structuredAttrs = true;
 
   src = fetchCrate {
     version = finalAttrs.version;
     crateName = "fs_watcher_lsp";
-    hash = "sha256-zahbi8RK8aDHcVOzIk5fCIh57+SjMGAVtUvtKhpMvF0=";
+    hash = "sha256-wk9rvrPJeZoyVcVpnSBiChWuHKMw/KjC84pqPvqGIdQ=";
   };
 
-  cargoHash = "sha256-w1i19IV/tjyl+W0NIjjbB0R9UpGrAUuK/yWbOZUKPUA=";
+  cargoHash = "sha256-7V+rJGi/N++teA/mN31NsayWXeEIZxW+ccgJ0OYdoRQ=";
 
   nativeBuildInputs = [
     pkg-config
