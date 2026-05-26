From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages: llvmPackages_21 -> llvmPackages_22
Date: Tue, 26 May 2026 20:01:02 +0000
Message-ID: <524570.patch.f833508a30b5@nixpkgs.nixlore.dev>
In-Reply-To: <524570@nixpkgs.nixlore.dev>
References: <524570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524570/commits/f833508a30b578e5df753d773da81b5e4cbee60c
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix  | 2 +-
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 208f11551127..8a3ac590a1c3 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -28,7 +28,7 @@ let
   inherit (localSystem) system;
   genericStdenv = import ../generic { defaultConfig = config; };
 
-  llvmVersion = "21"; # This needs to be updated when the default LLVM version is changed.
+  llvmVersion = "22"; # This needs to be updated when the default LLVM version is changed.
   sdkMajorVersion = lib.versions.major localSystem.darwinSdkVersion;
 
   commonImpureHostDeps = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06c2f88e70c7..cc7f992fcd1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3912,7 +3912,7 @@ with pkgs;
   libllvm = llvmPackages.libllvm;
   llvm-manpages = llvmPackages.llvm-manpages;
 
-  llvmPackages = llvmPackages_21;
+  llvmPackages = llvmPackages_22;
 
   inherit
     (rec {
