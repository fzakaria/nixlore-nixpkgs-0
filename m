From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl: 0.15.17 -> 0.15.18
Date: Tue, 08 Dec 2026 18:13:05 +0000
Message-ID: <599518.patch.8a8f45ffe468@nixpkgs.nixlore.dev>
In-Reply-To: <599518@nixpkgs.nixlore.dev>
References: <599518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599518/commits/8a8f45ffe468f458821b1081256aefe491bf9fbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 53eed5d83d7e..1a1ffee0c4b1 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -14,13 +14,13 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rtl";
-  version = "0.15.17";
+  version = "0.15.18";
 
   src = fetchFromGitHub {
     owner = "Ride-The-Lightning";
     repo = "RTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u/ok8DdIGEgB6m/+o2wi9YHv+Gr7yRiA9pM7yj447lU=";
+    hash = "sha256-2FrNrQX5s/EtBsk/D/XKZU3xosTI/COEJYXeSeoGhN4=";
 
     # Upstream's lockfile omits resolved URLs and integrity hashes for most dependencies.
     postFetch = ''
@@ -31,7 +31,7 @@ buildNpmPackage (finalAttrs: {
   # Match upstream's Docker image and its supported Node.js versions.
   nodejs = nodejs_24;
 
-  npmDepsHash = "sha256-la6umzjzE0CUYxbcw0CqAApsLA7d4OVpOZAtJB0n35M=";
+  npmDepsHash = "sha256-QMPSOVDvK9pZwvxU1tj/IXh3Yc0Kgr12au/j2uTyvaY=";
   # Some dependencies require Angular 21, while upstream still uses Angular 20.
   npmFlags = [ "--legacy-peer-deps" ];
   npmBuildScript = "buildfrontend";
