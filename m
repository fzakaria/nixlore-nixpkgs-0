From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.1.27 -> 0.1.28
Date: Thu, 01 Oct 2026 18:37:38 +0000
Message-ID: <569122.patch.1b95c662d565@nixpkgs.nixlore.dev>
In-Reply-To: <569122@nixpkgs.nixlore.dev>
References: <569122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569122/commits/1b95c662d565055722af05afe6e705daeec32fed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index 9157f48e4919..3de5e88b3031 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -16,7 +16,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.1.27";
+  version = "0.1.28";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sBBxtq1YXKbYoXtaEfoUWLJjfVgGKrfnXbPXYE798tQ=";
+    hash = "sha256-zxKZ0dGfg+4iEsxU+TVc7gvua/hSGNwnOpzr4EBQ1GM=";
   };
 
-  cargoHash = "sha256-Us7WkzNUPYCwv+UfdEwkZe9Xdk9ejwnEJ8t8ZPEWujA=";
+  cargoHash = "sha256-poK4PCR8GgcNDEl4MNYc1B7kLGPI3Zg9LYjLrqEQyvM=";
 
   nativeBuildInputs = [
     cmake
