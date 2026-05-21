From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-tar: 0-unstable-2026-05-13 -> 0-unstable-2026-06-15
Date: Thu, 21 May 2026 16:41:03 +0000
Message-ID: <522715.patch.4b6f1d958678@nixpkgs.nixlore.dev>
In-Reply-To: <522715@nixpkgs.nixlore.dev>
References: <522715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522715/commits/4b6f1d958678021de09af59379b978f1f50e98f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index 363d93ad702f..ca9bb5bb2386 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-tar";
-  version = "0-unstable-2026-05-13";
+  version = "0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "tar";
-    rev = "840b16bd8fd53a2fe4e8780d710014c2908b9870";
-    hash = "sha256-ZCTg7LEJdG6AzbR22l5MsNo17IO+eWO6dgFINx5xUeA=";
+    rev = "4c1c362e5766760b7ffc120f0ccf25a5344122c5";
+    hash = "sha256-oLa9KGqcSay3u6Jt3BMNz/evwS3g7u627qOhlqR+1Eg=";
   };
 
-  cargoHash = "sha256-tv+Rw7fS2llSJBVhfsGSGcovcdU+8ZYNa89K+LYdcFg=";
+  cargoHash = "sha256-xZqRhBq5zhCvJ6/qAXYNsylFpph6EiPobH0SuWHCtes=";
 
   cargoBuildFlags = [ "--workspace" ];
 
