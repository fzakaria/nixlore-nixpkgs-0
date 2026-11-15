From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mudlet: 5.1.0 -> 5.1.2
Date: Sun, 15 Nov 2026 09:48:43 +0000
Message-ID: <588525.patch.b020ad5fbef2@nixpkgs.nixlore.dev>
In-Reply-To: <588525@nixpkgs.nixlore.dev>
References: <588525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588525/commits/b020ad5fbef2786ca07ab962d9aa0740f31d29ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mudlet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mudlet/package.nix b/pkgs/by-name/mu/mudlet/package.nix
index 20c1868ef537..347f26b20753 100644
--- a/pkgs/by-name/mu/mudlet/package.nix
+++ b/pkgs/by-name/mu/mudlet/package.nix
@@ -37,7 +37,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mudlet";
-  version = "5.1.0";
+  version = "5.1.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "Mudlet";
     rev = "Mudlet-${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-SPk4uxBZiZgufU0+OHHgQoGTdcT4SPeyEyJ6142kAVs=";
+    hash = "sha256-UaxG2pJVYPSilIphandpcZcJUq/enbVVUPvYgZz2nm4=";
   };
 
   nativeBuildInputs = [
