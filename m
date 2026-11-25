From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oo7: 0.7.1 -> 0.7.3
Date: Wed, 25 Nov 2026 08:29:22 +0000
Message-ID: <592929.patch.a8acc8c76f77@nixpkgs.nixlore.dev>
In-Reply-To: <592929@nixpkgs.nixlore.dev>
References: <592929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592929/commits/a8acc8c76f77bb8e82ab4cfe4413b996ce16a036
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oo/oo7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
index 620e7f554d9a..bf03242375b4 100644
--- a/pkgs/by-name/oo/oo7/package.nix
+++ b/pkgs/by-name/oo/oo7/package.nix
@@ -10,20 +10,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oo7";
-  version = "0.7.1";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "linux-credentials";
     repo = "oo7";
     tag = finalAttrs.version;
-    hash = "sha256-mwmMCr3qmkMnm0L0W5XDJawM2GtM4SIXqtJSfaW/pgY=";
+    hash = "sha256-9ObDRx/+/meVvPsh6ycizKB9Nf5AqFLd9qucJ0Na5GQ=";
   };
 
   # TODO: this won't cover tests from the client crate
   # Additionally cargo-credential will also not be built here
   buildAndTestSubdir = "cli";
 
-  cargoHash = "sha256-K0S3J6i3tf/yeu8dkrIvoKlImyFq+JipDrLz5bFy8q4=";
+  cargoHash = "sha256-CNbfgR+E0haWjuYyd8ChQNrBuEE5TzKAEW17aQRWgt8=";
 
   nativeBuildInputs = [ pkg-config ];
 
