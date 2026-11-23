From: "st3ffn" <funk.up.up@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] uptime-kuma: 2.5.10 -> 2.5.12
Date: Mon, 23 Nov 2026 21:25:15 +0000
Message-ID: <592270.patch.a79f59bd73d3@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/a79f59bd73d3830a8a8ea336c3f44e3602bb15e9
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uptime-kuma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index 9ba92c06d736..4c259909ac72 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "uptime-kuma";
-  version = "2.5.10";
+  version = "2.5.12";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,10 +18,10 @@ buildNpmPackage (finalAttrs: {
     owner = "louislam";
     repo = "uptime-kuma";
     tag = finalAttrs.version;
-    hash = "sha256-6eATVKj9xnBJOrTrj+KzTeKsE4A4QbQ5cKZ0RcawojY=";
+    hash = "sha256-AibXoazv1d79ORKF4CERMz0LauTxO2wAGohDd1szz5U=";
   };
 
-  npmDepsHash = "sha256-ZZ74CpmHsrxprQY+b33AVH8jGgPq/Z9tw3nrA23sNuE=";
+  npmDepsHash = "sha256-qR2DmvaflGcsACy4Jb91SY2XBB4HlCJOTG1iUHTSHUc=";
 
   patches = [
     # Fixes the permissions of the database being not set correctly
