From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quint: 0.29.0 -> 0.29.1
Date: Mon, 20 Oct 2025 03:43:56 +0000
Message-ID: <453700.patch.3f4b707ea89f@nixpkgs.nixlore.dev>
In-Reply-To: <453700@nixpkgs.nixlore.dev>
References: <453700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453700/commits/3f4b707ea89f5f720f33a21925a76abd8e6cd751
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quint/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
index 3c62a4d8426f..2b48be3b4102 100644
--- a/pkgs/by-name/qu/quint/package.nix
+++ b/pkgs/by-name/qu/quint/package.nix
@@ -18,8 +18,8 @@
 }:
 
 let
-  version = "0.29.0";
-  apalacheVersion = "0.50.3";
+  version = "0.29.1";
+  apalacheVersion = "0.51.1";
   evaluatorVersion = "0.3.0";
 
   metaCommon = {
@@ -34,7 +34,7 @@ let
     owner = "informalsystems";
     repo = "quint";
     tag = "v${version}";
-    hash = "sha256-q2pahCsNNJEVivRBijFw5YUCWDzLAtZSYRgxaaROTLo=";
+    hash = "sha256-lnvtyL4GKOyKdBDC5vevx5LgaiB7xTkfuN1rRTxKyv4=";
   };
 
   # Build the Quint CLI from source
@@ -46,7 +46,7 @@ let
 
     sourceRoot = "${src.name}/quint";
 
-    npmDepsHash = "sha256-wbjktm7A1ey25rWbtBD5uvD1mM9vbwBhGIX5ECzJThI=";
+    npmDepsHash = "sha256-CBwovC7PTdjJHwL9lKRlJbl8rNjd9J3hVBFJz24+cbw=";
 
     npmBuildScript = "compile";
 
@@ -88,7 +88,7 @@ let
   # Download Apalache. It runs on the JVM, so no need to build it from source.
   apalacheDist = fetchzip {
     url = "https://github.com/apalache-mc/apalache/releases/download/v${apalacheVersion}/apalache.tgz";
-    hash = "sha256-pePoXbuJq1UNt0yY/Is3jFHtvvX3r/yjOoqG4clsgBw=";
+    hash = "sha256-xYQQH9XxPwf3+YmjiRs7XlW49LdHrEnMeuvd16Ir0B4=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
