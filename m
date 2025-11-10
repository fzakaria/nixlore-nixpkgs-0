From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topgrade: 16.1.2 -> 16.2.0
Date: Mon, 10 Nov 2025 18:57:00 +0000
Message-ID: <460427.patch.29b636859b2f@nixpkgs.nixlore.dev>
In-Reply-To: <460427@nixpkgs.nixlore.dev>
References: <460427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460427/commits/29b636859b2fd0caf10a29454022ccf09398ba0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topgrade/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topgrade/package.nix b/pkgs/by-name/to/topgrade/package.nix
index 97807599db2e..3c5b7037e7f5 100644
--- a/pkgs/by-name/to/topgrade/package.nix
+++ b/pkgs/by-name/to/topgrade/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "topgrade";
-  version = "16.1.2";
+  version = "16.2.0";
 
   src = fetchFromGitHub {
     owner = "topgrade-rs";
     repo = "topgrade";
     rev = "v${version}";
-    hash = "sha256-oDIEvBM7TDJlnkZSHkbtIUGRJ+RK48u9S4tuMeKSwO0=";
+    hash = "sha256-sUmFw1YDxluATm+Ax/XqLcr/BJ2m1X/PAeXeRMxQLAU=";
   };
 
-  cargoHash = "sha256-9jfKnjCbxo47qUWYdqBHoObxth3pporRZ0oauCkWwkc=";
+  cargoHash = "sha256-t8EXJzPlJthykrnlbR/scTnNHOb3rFR0Fqolvd0tH7s=";
 
   nativeBuildInputs = [
     installShellFiles
