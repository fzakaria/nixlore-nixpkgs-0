From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmon: 16q -> 16s
Date: Tue, 25 Nov 2025 12:37:15 +0000
Message-ID: <464917.patch.c42f39ae7fc6@nixpkgs.nixlore.dev>
In-Reply-To: <464917@nixpkgs.nixlore.dev>
References: <464917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464917/commits/c42f39ae7fc6b82bbe63782c47cb2c94792e89f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nm/nmon/package.nix b/pkgs/by-name/nm/nmon/package.nix
index 392641dcb867..6f1e527f9fed 100644
--- a/pkgs/by-name/nm/nmon/package.nix
+++ b/pkgs/by-name/nm/nmon/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nmon";
-  version = "16q";
+  version = "16s";
 
   src = fetchurl {
     url = "mirror://sourceforge/nmon/lmon${finalAttrs.version}.c";
-    sha256 = "sha256-G3ioFnLBkpGz0RpuMZ3ZsjoCKiYtuh786gCNbfUaylE=";
+    hash = "sha256-BzbOD3KeSMEkp7pWbAacWiNFEcycasknfakvi7RPKxE=";
   };
 
   buildInputs = [ ncurses ];
