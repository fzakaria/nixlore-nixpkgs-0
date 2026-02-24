From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: 1.0.21-unstable-2026-01-22 -> 1.0.21-unstable-2026-02-11
Date: Tue, 24 Feb 2026 21:59:42 +0000
Message-ID: <493807.patch.da7d186813d1@nixpkgs.nixlore.dev>
In-Reply-To: <493807@nixpkgs.nixlore.dev>
References: <493807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493807/commits/da7d186813d1a957759330d9c907ce0a252417b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsodium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index 8cb1249f1da9..a9d793ea0ea8 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsodium";
-  version = "1.0.21-unstable-2026-01-22";
+  version = "1.0.21-unstable-2026-02-11";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "libsodium";
-    rev = "f6c18801a8a9be6a1bef4af177098b8de88f7880";
-    hash = "sha256-TFPyC6JzkDQe1er4GfaM2TzSRTXqm5XS8Sxq2V6grLM=";
+    rev = "e18eee6532f5dc4b0f7ee99024e24bf4c8e12fc2";
+    hash = "sha256-S/uQtt4m5OyGo9yBb4UARV0Xcwtd/I6tCRJilcx8XBM=";
   };
 
   outputs = [
