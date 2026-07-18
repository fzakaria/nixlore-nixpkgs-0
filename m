From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oqs-provider: 0.11.0-unstable-2026-08-28
Date: Sat, 18 Jul 2026 08:57:23 +0000
Message-ID: <543164.patch.60297a4f1659@nixpkgs.nixlore.dev>
In-Reply-To: <543164@nixpkgs.nixlore.dev>
References: <543164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543164/commits/60297a4f16597de796c861205f9e01272a448ac4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oq/oqs-provider/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
index c6d8a7bfad8f..491bb7b6624f 100644
--- a/pkgs/by-name/oq/oqs-provider/package.nix
+++ b/pkgs/by-name/oq/oqs-provider/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "oqs-provider";
-  version = "0.11.0";
+  version = "0.11.0-unstable-2026-08-28";
 
   src = fetchFromGitHub {
     owner = "open-quantum-safe";
     repo = "oqs-provider";
-    tag = finalAttrs.version;
-    hash = "sha256-7nPYnlq6/GokWceHk1ZcnZo9A1z6LMtLBGM61zHvcyY=";
+    rev = "dfefe2db4bca998e497bbaa132340b4a5d50e80e";
+    hash = "sha256-Fp0h04uXC+RN3IT13wK8AXxv/cRqMbyvmQrZhFUXOKY=";
   };
 
   nativeBuildInputs = [
