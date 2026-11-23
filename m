From: "st3ffn" <funk.up.up@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uptime-kuma: 2.5.10 -> 2.5.12
Date: Mon, 23 Nov 2026 19:07:25 +0000
Message-ID: <592221.patch.a48f996145ef@nixpkgs.nixlore.dev>
In-Reply-To: <592221@nixpkgs.nixlore.dev>
References: <592221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592221/commits/a48f996145efefd97e3c5d55a907c6b33e9cb15f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a79f59bd73d3830a8a8ea336c3f44e3602bb15e9)
---
 pkgs/by-name/up/uptime-kuma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index 1f4b73a2fe75..09065ce9808a 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "uptime-kuma";
-  version = "2.5.10";
+  version = "2.5.12";
 
   src = fetchFromGitHub {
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
