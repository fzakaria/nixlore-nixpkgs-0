From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnetcdf: 1.14.1 -> 1.15.0-alpha
Date: Thu, 30 Oct 2025 10:22:04 +0000
Message-ID: <456964.patch.3d3d58783ec4@nixpkgs.nixlore.dev>
In-Reply-To: <456964@nixpkgs.nixlore.dev>
References: <456964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456964/commits/3d3d58783ec472022f3c12309670c4384a116d89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnetcdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pn/pnetcdf/package.nix b/pkgs/by-name/pn/pnetcdf/package.nix
index 94011e5b4eb0..7e22046b54b8 100644
--- a/pkgs/by-name/pn/pnetcdf/package.nix
+++ b/pkgs/by-name/pn/pnetcdf/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pnetcdf";
-  version = "1.14.1";
+  version = "1.15.0-alpha";
 
   src = fetchFromGitHub {
     owner = "Parallel-NetCDF";
     repo = "PnetCDF";
     tag = "checkpoint.${finalAttrs.version}";
-    hash = "sha256-nz40Ji9qh6UatlLOuChsWYvHwfVNacJI87usGBcYyFk=";
+    hash = "sha256-FAsBr8jWzJcRWSpfq8MLov6G9WmkRKAmFz6PSZ7qUWU=";
   };
 
   nativeBuildInputs = [
