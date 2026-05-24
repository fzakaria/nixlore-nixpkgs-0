From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-server: 1.4.9 -> 1.5.1
Date: Sun, 24 May 2026 08:20:42 +0000
Message-ID: <523566.patch.2cf145b1e2fb@nixpkgs.nixlore.dev>
In-Reply-To: <523566@nixpkgs.nixlore.dev>
References: <523566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523566/commits/2cf145b1e2fb6ef044a207674903c8663536643f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonic-server/package.nix b/pkgs/by-name/so/sonic-server/package.nix
index 6a3ec64fff4e..d588af27b59c 100644
--- a/pkgs/by-name/so/sonic-server/package.nix
+++ b/pkgs/by-name/so/sonic-server/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sonic-server";
-  version = "1.4.9";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "valeriansaliou";
     repo = "sonic";
     tag = "v${version}";
-    hash = "sha256-PTujR3ciLRvbpiqStNMx3W5fkUdW2dsGmCj/iFRTKJM=";
+    hash = "sha256-gTkRxC6E8MHQ7bJkuhB1pSWN1DVzr6O8WQSaN7OQ/c0=";
   };
 
-  cargoHash = "sha256-RO4wY7FMwczZeR4GOxA3mwfBJZKPToOJJKGZb48yHJA=";
+  cargoHash = "sha256-nU/tYVAdyD9he84H0l/DozzfYcmCztGBgJDUmra6Ebc=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
