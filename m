From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/41] Update all-packages.nix
Date: Thu, 21 Aug 2025 11:31:43 +0000
Message-ID: <435551.patch.529acbc9de2f@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/529acbc9de2f88a0ef2c94b19d4f8103c5a0d2d5
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b76407c6de7f..8f5bf10ccee2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4893,10 +4893,6 @@ with pkgs;
   gcc15Stdenv = overrideCC gccStdenv buildPackages.gcc15;
 
   gobjcStdenv = overrideCC gccStdenv buildPackages.gobjc;
-  gobjc9Stdenv = overrideCC gccStdenv buildPackages.gobjc9;
-  gobjc10Stdenv = overrideCC gccStdenv buildPackages.gobjc10;
-  gobjc11Stdenv = overrideCC gccStdenv buildPackages.gobjc11;
-  gobjc12Stdenv = overrideCC gccStdenv buildPackages.gobjc12;
   gobjc13Stdenv = overrideCC gccStdenv buildPackages.gobjc13;
   gobjc14Stdenv = overrideCC gccStdenv buildPackages.gobjc14;
   gobjc15Stdenv = overrideCC gccStdenv buildPackages.gobjc15;
