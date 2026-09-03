From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.0.58 -> 0.0.59
Date: Thu, 03 Sep 2026 21:33:40 +0000
Message-ID: <559658.patch.2688eafeea47@nixpkgs.nixlore.dev>
In-Reply-To: <559658@nixpkgs.nixlore.dev>
References: <559658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559658/commits/2688eafeea47cf42ac081e8d5932ca7ee3818b5b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zensical/zensical/releases/tag/v0.0.59
---
 pkgs/by-name/ze/zensical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
index 3360a606e0f5..e060d93c3ae3 100644
--- a/pkgs/by-name/ze/zensical/package.nix
+++ b/pkgs/by-name/ze/zensical/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "zensical";
-  version = "0.0.58";
+  version = "0.0.59";
   pyproject = true;
 
   # We fetch from PyPi, because GitHub repo does not contain all sources.
@@ -16,12 +16,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # We could combine sources, but then nix-update won't work.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-P90LH2arWvhWylxkK3G0m9Wtxr2IW54OwhoY+Pp5SlA=";
+    hash = "sha256-Kzw61WG7x4EUS2jHp1JG8ehZ0+gDGSIfWdkn0infIdU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-0exn2UoAOTMH1Vw5Pg+Nov3qSWM+PQf2H1h1ToZajOA=";
+    hash = "sha256-vg8WuSFiXkpead2zfbWJ9nkV/B4BZ2P3Z5fIGIPzRi4=";
   };
 
   nativeBuildInputs = with rustPlatform; [
