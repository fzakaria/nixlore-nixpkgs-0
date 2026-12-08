From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beekeeper-studio: 6.3.3 -> 6.3.5
Date: Tue, 08 Dec 2026 09:17:45 +0000
Message-ID: <599129.patch.3a90d74d9a05@nixpkgs.nixlore.dev>
In-Reply-To: <599129@nixpkgs.nixlore.dev>
References: <599129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599129/commits/3a90d74d9a0531146e6be14b7b03dc48015a2ec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beekeeper-studio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index c16837f2fcc4..22c8acd159f5 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "beekeeper-studio";
-  version = "6.3.3";
+  version = "6.3.5";
 
   src =
     let
@@ -58,9 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${finalAttrs.version}/${asset}";
       hash = selectSystem {
-        x86_64-linux = "sha256-FUFwASCibLgcaaRXDJ9z0pMVVaSKQJ3Ag7xRobY0VFU=";
-        aarch64-linux = "sha256-VEIqS+PIHOezveftexoKMv3DGDKQAVmaT57aWJKnoS4=";
-        aarch64-darwin = "sha256-WsWr/KgVySr5cnIBJJl+f8lrW96/OF7W4VJiyQ0p9CU=";
+        x86_64-linux = "sha256-CpNklsnv5XrKI2DNsvYgprvfp91OcprhJTWe1Um4uJc=";
+        aarch64-linux = "sha256-GRqOwRxIjXA/rM6HVq12E10HX7dByRMIYnggyg4FQbs=";
+        aarch64-darwin = "sha256-lixTKoe9nBYPZSllDc/0zs5UrL3sRgq7aKns+OxGUbE=";
       };
     };
 
