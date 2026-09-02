From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.0.57 -> 0.0.58
Date: Wed, 02 Sep 2026 22:53:13 +0000
Message-ID: <559311.patch.b988ea8a3d59@nixpkgs.nixlore.dev>
In-Reply-To: <559311@nixpkgs.nixlore.dev>
References: <559311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559311/commits/b988ea8a3d595c371c8cd8b78b0c979859519cbb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zensical/zensical/releases/tag/v0.0.58
---
 pkgs/by-name/ze/zensical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
index d2206a10e7fc..3360a606e0f5 100644
--- a/pkgs/by-name/ze/zensical/package.nix
+++ b/pkgs/by-name/ze/zensical/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zensical";
-  version = "0.0.57";
+  version = "0.0.58";
   pyproject = true;
 
   # We fetch from PyPi, because GitHub repo does not contain all sources.
@@ -16,12 +16,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # We could combine sources, but then nix-update won't work.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Jfy9+JpXFTzDrREIqJ0XxyJtpdPFUaiDnGnL2cRyqdg=";
+    hash = "sha256-P90LH2arWvhWylxkK3G0m9Wtxr2IW54OwhoY+Pp5SlA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-fYxlXuR5YnNCisjtDvQlpIAQQEbyxj6E6nTNuyoyE8s=";
+    hash = "sha256-0exn2UoAOTMH1Vw5Pg+Nov3qSWM+PQf2H1h1ToZajOA=";
   };
 
   nativeBuildInputs = with rustPlatform; [
