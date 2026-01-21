From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] grpc: update package sha256 sums
Date: Wed, 21 Jan 2026 15:38:22 +0000
Message-ID: <482317.patch.04b451714f93@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/04b451714f937c49c4d55e2692305263cc93b4ab
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc/package.nix     | 14 +++++++-------
 pkgs/by-name/gr/grpc_cli/package.nix |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index 2763b6a619f6..f25b1f43b31a 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -26,13 +26,13 @@
 stdenv.mkDerivation rec {
   pname = "grpc";
   version = "1.76.0"; # N.B: if you change this, please update:
-  # pythonPackages.grpcio
-  # pythonPackages.grpcio-channelz
-  # pythonPackages.grpcio-health-checking
-  # pythonPackages.grpcio-reflection
-  # pythonPackages.grpcio-status
-  # pythonPackages.grpcio-testing
-  # pythonPackages.grpcio-tools
+  # python3Packages.grpcio
+  # python3Packages.grpcio-channelz
+  # python3Packages.grpcio-health-checking
+  # python3Packages.grpcio-reflection
+  # python3Packages.grpcio-status
+  # python3Packages.grpcio-testing
+  # python3Packages.grpcio-tools
 
   src = fetchFromGitHub {
     owner = "grpc";
diff --git a/pkgs/by-name/gr/grpc_cli/package.nix b/pkgs/by-name/gr/grpc_cli/package.nix
index 46660512315c..5336fb439a97 100644
--- a/pkgs/by-name/gr/grpc_cli/package.nix
+++ b/pkgs/by-name/gr/grpc_cli/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     owner = "grpc";
     repo = "grpc";
     rev = "v${version}";
-    hash = "sha256-SnKK52VLO4MM/ftfmzRV/LeLfOucdIyHMyWk6EKRfvM=";
+    hash = "sha256-f25ccZC0pJw00ETgxBtXU6+0OnlJsV7zXjK/ayiCIJY=";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [
