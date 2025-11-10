From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dxx-rebirth: 0.60.0-beta2-unstable-2025-05-24 -> 0.60.0-beta2-unstable-2026-08-23
Date: Mon, 10 Nov 2025 18:10:52 +0000
Message-ID: <460414.patch.c225040a3aee@nixpkgs.nixlore.dev>
In-Reply-To: <460414@nixpkgs.nixlore.dev>
References: <460414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460414/commits/c225040a3aeea8f88e32eee64084cb4cff54fcff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxx-rebirth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dx/dxx-rebirth/package.nix b/pkgs/by-name/dx/dxx-rebirth/package.nix
index 8d52835a5457..6ffe035b8414 100644
--- a/pkgs/by-name/dx/dxx-rebirth/package.nix
+++ b/pkgs/by-name/dx/dxx-rebirth/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "dxx-rebirth";
-  version = "0.60.0-beta2-unstable-2025-05-24";
+  version = "0.60.0-beta2-unstable-2026-08-23";
 
   src = fetchFromGitHub {
     owner = "dxx-rebirth";
     repo = "dxx-rebirth";
-    rev = "7a84b3f307ac6f72fd440e55b149d7c2c942dfaf";
-    hash = "sha256-b3rMitf2kw8y0EXwxeKKB8bqzCUaIaMQmpV1gtdcLis=";
+    rev = "cb0473dbd5fb6e261223080ba1e60b6d7a228954";
+    hash = "sha256-tW700G15LiIZqxomlYdMO4PZfbjYmInyuSqrl2RXN1w=";
   };
 
   nativeBuildInputs = [
