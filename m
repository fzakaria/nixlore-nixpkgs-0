From: "Angelo Delefortrie" <angelo.delefortrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swagger-typescript-api: 13.12.4 -> 13.13.0
Date: Sat, 19 Sep 2026 05:25:04 +0000
Message-ID: <564787.patch.744c4da6e21b@nixpkgs.nixlore.dev>
In-Reply-To: <564787@nixpkgs.nixlore.dev>
References: <564787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564787/commits/744c4da6e21b6d8801ee2cd9364d3cb891e12794
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-typescript-api/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sw/swagger-typescript-api/package.nix b/pkgs/by-name/sw/swagger-typescript-api/package.nix
index e3f4c362520e..4c1aa4af0709 100644
--- a/pkgs/by-name/sw/swagger-typescript-api/package.nix
+++ b/pkgs/by-name/sw/swagger-typescript-api/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "swagger-typescript-api";
-  version = "13.12.4";
+  version = "13.13.0";
 
   src = fetchFromGitHub {
     owner = "acacode";
     repo = "swagger-typescript-api";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Xy67aqkZAB54dz9yabJHvOLilb2C/oe8ZCprnqfBBj4=";
+    hash = "sha256-lV24rJwgmcTODyvb/qkpKWII4EhKd+xGrs1uwjuSVq4=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -58,9 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     outputHash =
       {
-        aarch64-darwin = "sha256-6ECRpzXybtVEkuk4IIkinO8fT1l5vEkQk1U+8nr5gg8=";
-        aarch64-linux = "sha256-7hR5cS8fFN1Eb82eKF+B24FdznfQn5roRqGe9dHk5H4=";
-        x86_64-linux = "sha256-0jTq1Ds8CNDGOaXZlBgtl5IspoLTGzfXwOhR9MwhoYQ=";
+        aarch64-darwin = "sha256-BBHQGnSAZ6sgVDX2cTnConqRPjY5umeDHE2lIkvuyo4=";
+        aarch64-linux = "sha256-0S9nKVlzv7WQvUXQZ8ZGU+kWhDYP7ciOIUtpdT8ehCA=";
+        x86_64-linux = "sha256-vGApFxnG7X9XBZu0z4HpyarNnVFUZk7eq+pQKXS+O5E=";
       }
       .${stdenv.hostPlatform.system}
         or (throw "${finalAttrs.pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet.");
