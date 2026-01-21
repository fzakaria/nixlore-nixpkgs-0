From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.xpadneo: remove bluez from build inputs
Date: Wed, 21 Jan 2026 11:44:29 +0000
Message-ID: <482260.patch.a0ddfd7ba552@nixpkgs.nixlore.dev>
In-Reply-To: <482260@nixpkgs.nixlore.dev>
References: <482260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482260/commits/a0ddfd7ba55260e8cd0648817dab08708fc3044e
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xpadneo/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/xpadneo/default.nix b/pkgs/os-specific/linux/xpadneo/default.nix
index e4cfc0a462de..37e2709776d8 100644
--- a/pkgs/os-specific/linux/xpadneo/default.nix
+++ b/pkgs/os-specific/linux/xpadneo/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   kernel,
   kernelModuleMakeFlags,
-  bluez,
   nixosTests,
   nix-update-script,
 }:
@@ -25,7 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
-  buildInputs = [ bluez ];
 
   makeFlags = kernelModuleMakeFlags ++ [
     "-C"
