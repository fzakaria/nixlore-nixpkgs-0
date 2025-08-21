From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/41] Update all-packages.nix
Date: Thu, 21 Aug 2025 11:31:47 +0000
Message-ID: <435551.patch.43382062977e@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/43382062977e5f63c710646caeca48b797decdfd
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f5bf10ccee2..198af1630495 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4893,9 +4893,6 @@ with pkgs;
   gcc15Stdenv = overrideCC gccStdenv buildPackages.gcc15;
 
   gobjcStdenv = overrideCC gccStdenv buildPackages.gobjc;
-  gobjc13Stdenv = overrideCC gccStdenv buildPackages.gobjc13;
-  gobjc14Stdenv = overrideCC gccStdenv buildPackages.gobjc14;
-  gobjc15Stdenv = overrideCC gccStdenv buildPackages.gobjc15;
 
   # This is not intended for use in nixpkgs but for providing a faster-running
   # compiler to nixpkgs users by building gcc with reproducibility-breaking
