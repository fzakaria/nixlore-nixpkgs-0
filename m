From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/OWNERS: drop natsukium for top-level python files
Date: Sat, 30 May 2026 10:03:57 +0000
Message-ID: <525897.patch.a9a2f5721354@nixpkgs.nixlore.dev>
In-Reply-To: <525897@nixpkgs.nixlore.dev>
References: <525897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525897/commits/a9a2f57213541778101168fe8781060327ac9154
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No active package set maintenance for over a year.

(cherry picked from commit cf8d099cdcef8e95158a4b0ccade55b41dfc50c1)
---
 ci/OWNERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 66055144f662..6b53ab4c3c9c 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -188,8 +188,6 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /maintainers/scripts/update-python-libraries  @mweinelt @natsukium
 /pkgs/by-name/up/update-python-libraries      @mweinelt @natsukium
 /pkgs/development/interpreters/python         @mweinelt @natsukium
-/pkgs/top-level/python-packages.nix                     @natsukium
-/pkgs/top-level/release-python.nix                      @natsukium
 
 # CUDA
 /pkgs/top-level/cuda-packages.nix             @NixOS/cuda-maintainers
