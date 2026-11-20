From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake-edit: 0.4.0 -> 0.4.1
Date: Fri, 20 Nov 2026 18:12:52 +0000
Message-ID: <590943.patch.d21b5e7ee009@nixpkgs.nixlore.dev>
In-Reply-To: <590943@nixpkgs.nixlore.dev>
References: <590943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590943/commits/d21b5e7ee009d53f8ca4df7d47f244b147d2f9e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flake-edit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flake-edit/package.nix b/pkgs/by-name/fl/flake-edit/package.nix
index 233bcca4909c..a4d64ddcf85d 100644
--- a/pkgs/by-name/fl/flake-edit/package.nix
+++ b/pkgs/by-name/fl/flake-edit/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flake-edit";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "a-kenji";
     repo = "flake-edit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Cyv26VH7XvsMNAMBOImQGoadr0LeqBpapaxKFAEM88s=";
+    hash = "sha256-YQw44sh//aOufTNyFRit8PxcpR++/98LhxBgQadqJzY=";
   };
 
-  cargoHash = "sha256-6RxjQI1gUprJvaj8rAsJ1LbCSbis8AVjKIEN41uRflw=";
+  cargoHash = "sha256-5jYR4herhAa2q2cCrqcUOBG3mxb4XZzmOXIhc4nxShU=";
 
   nativeBuildInputs = [
     installShellFiles
