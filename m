From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nail-parquet: 1.6.5 -> 1.9.0
Date: Wed, 22 Apr 2026 14:41:12 +0000
Message-ID: <512397.patch.cd22fed3c00d@nixpkgs.nixlore.dev>
In-Reply-To: <512397@nixpkgs.nixlore.dev>
References: <512397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512397/commits/cd22fed3c00d5cd70a09ca55eabe635b5ca76ede
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nail-parquet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nail-parquet/package.nix b/pkgs/by-name/na/nail-parquet/package.nix
index c0e2a035c5e0..3cfebd7c5af6 100644
--- a/pkgs/by-name/na/nail-parquet/package.nix
+++ b/pkgs/by-name/na/nail-parquet/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nail-parquet";
-  version = "1.6.5";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "Vitruves";
     repo = "nail-parquet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CPiOeaESerQj+nV0hQIGv06/MFP8s7p9olpmhnWpAAg=";
+    hash = "sha256-IDGVdC4jvDfFTP0N0LAi8MTGdUOCT6A7mKXIz2au6jY=";
   };
 
-  cargoHash = "sha256-x4BJZcQkisw9hA/TBzSSdkxh7oUNL0OD3H/v67otYj8=";
+  cargoHash = "sha256-c4yuXCQAlwpDlKURwN51d3AI+m7cUNGRdgl29qgWIvA=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
