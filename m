From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.22 -> 2.2.29
Date: Mon, 16 Nov 2026 06:44:27 +0000
Message-ID: <588913.patch.f14fdbf233bb@nixpkgs.nixlore.dev>
In-Reply-To: <588913@nixpkgs.nixlore.dev>
References: <588913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588913/commits/f14fdbf233bba8c10bb1c0ad9541a1f146e790fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 4c1d2612aca5..7c77a76c3197 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.22";
+  version = "2.2.29";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-UFs43q00fHGs1i0vtxabAss29sG6oPIZOn23wHf0cLA=";
+      hash = "sha256-Q4dGfBID9wi3K6NAB/JFxQHrs4wqtPq9hBVd5zEJ07Q=";
     };
 
   patches = [
