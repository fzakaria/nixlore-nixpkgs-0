From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headlamp-server: 0.43.0 -> 0.46.0
Date: Sat, 29 Aug 2026 14:12:02 +0000
Message-ID: <557707.patch.0f4e2ed282dd@nixpkgs.nixlore.dev>
In-Reply-To: <557707@nixpkgs.nixlore.dev>
References: <557707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557707/commits/0f4e2ed282dd273d0c8536834f96b0946b3b7922
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headlamp-frontend/package.nix | 2 +-
 pkgs/by-name/he/headlamp-server/package.nix   | 6 +++---
 pkgs/by-name/he/headlamp/package.nix          | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/headlamp-frontend/package.nix b/pkgs/by-name/he/headlamp-frontend/package.nix
index 10866da81cbb..6ff4b842923b 100644
--- a/pkgs/by-name/he/headlamp-frontend/package.nix
+++ b/pkgs/by-name/he/headlamp-frontend/package.nix
@@ -12,7 +12,7 @@ buildNpmPackage {
 
   sourceRoot = "${headlamp-server.src.name}/frontend";
 
-  npmDepsHash = "sha256-v8aMlOk2JD2DzcUMWTK+2QP44n1Nl0LQPcIry7W51vg=";
+  npmDepsHash = "sha256-A/z5eQf1CrLLinQkX5dBDeZkULWxAhGSD9bvOL8SBqk=";
 
   postPatch = ''
     chmod -R u+w ../app
diff --git a/pkgs/by-name/he/headlamp-server/package.nix b/pkgs/by-name/he/headlamp-server/package.nix
index 8db3763c03fe..0b3b1d2e3f2a 100644
--- a/pkgs/by-name/he/headlamp-server/package.nix
+++ b/pkgs/by-name/he/headlamp-server/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "headlamp-server";
-  version = "0.43.0";
+  version = "0.46.0";
 
   __structuredAttrs = true;
 
@@ -16,12 +16,12 @@ buildGoModule (finalAttrs: {
     owner = "kubernetes-sigs";
     repo = "headlamp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6TGKBKR0WR4Xv7lGCgMFVG/nc19oMOP5cJcgT0bw6Ag=";
+    hash = "sha256-chDlfZvfXXaKrY4k1xQ4EO+J0KY4J/kBoYInytIECmk=";
   };
 
   modRoot = "backend";
 
-  vendorHash = "sha256-U0H1Dj38ajRGFqcWszveWckxenaKa4nrPg81GyIpS0U=";
+  vendorHash = "sha256-of7baM59Kqm77YpAgK1XM95b/LnctUlKqwXAdMvG8d4=";
 
   # Don't embed frontend - Electron serves it directly. This also prevents
   # the server from auto-opening a browser window.
diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
index 6a5fef440f67..d2c6a4fc13dc 100644
--- a/pkgs/by-name/he/headlamp/package.nix
+++ b/pkgs/by-name/he/headlamp/package.nix
@@ -17,7 +17,7 @@ buildNpmPackage {
 
   sourceRoot = "${headlamp-server.src.name}/app";
 
-  npmDepsHash = "sha256-gZr+ni3dmrjqHDwoFxgGM0/Kf3R1Qy2SZetLtGtDY+0=";
+  npmDepsHash = "sha256-gCcn2H9p90DomI9rdjShormfwN0j6icSlBXbuVJ06gk=";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
