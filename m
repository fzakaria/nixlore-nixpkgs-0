From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bendsql: 0.34.2 -> 0.34.3
Date: Mon, 16 Nov 2026 10:16:09 +0000
Message-ID: <588953.patch.f12cf88453a7@nixpkgs.nixlore.dev>
In-Reply-To: <588953@nixpkgs.nixlore.dev>
References: <588953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588953/commits/f12cf88453a787388684e1aeb3abbba2d3453ffa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bendsql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bendsql/package.nix b/pkgs/by-name/be/bendsql/package.nix
index 6405b260da12..69bb0913d390 100644
--- a/pkgs/by-name/be/bendsql/package.nix
+++ b/pkgs/by-name/be/bendsql/package.nix
@@ -14,14 +14,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "bendsql";
-  version = "0.34.2";
+  version = "0.34.3";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-TSHUts54DfgWMTHuCUzjRdDVx6QXpOm+5Lhli6rlnqQ=";
+    hash = "sha256-AGApCnVfUcoK4md/6PyD6W9jK0j3HTdQJB7b51g/HhM=";
   };
 
-  cargoHash = "sha256-ST2ybXxXMd5MRFaITEoFRw0/yx+dOkff6vVm3mW87A4=";
+  cargoHash = "sha256-n0U7PE7ixX+3WPWzbYgwkZb65T0BS31N9JQffdgHOJY=";
 
   nativeBuildInputs = [ pkg-config ];
 
