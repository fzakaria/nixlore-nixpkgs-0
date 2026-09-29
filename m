From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.netcdf: 1.0.20 -> 1.0.21
Date: Tue, 29 Sep 2026 17:25:55 +0000
Message-ID: <568333.patch.65802cb88984@nixpkgs.nixlore.dev>
In-Reply-To: <568333@nixpkgs.nixlore.dev>
References: <568333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568333/commits/65802cb889844eb40c64f6873052f90e2c05d421
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/netcdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/netcdf/default.nix b/pkgs/development/octave-modules/netcdf/default.nix
index ddb76e411052..fd2b401de016 100644
--- a/pkgs/development/octave-modules/netcdf/default.nix
+++ b/pkgs/development/octave-modules/netcdf/default.nix
@@ -10,13 +10,13 @@
 
 buildOctavePackage rec {
   pname = "netcdf";
-  version = "1.0.20";
+  version = "1.0.21";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "octave-netcdf";
     tag = "v${version}";
-    sha256 = "sha256-47+8daOrPjjsVWi6Sz2V/GNK4vQ5nbGCrQmgnZRap+k=";
+    sha256 = "sha256-k3LXfogxaYHYrKtedCyVgsid2AKnYgJxscAEPaAya6o=";
   };
 
   nativeBuildInputs = [
