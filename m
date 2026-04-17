From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/73] haskellPackages: update hackage2nix configuration to match generated output
Date: Fri, 17 Apr 2026 12:28:59 +0000
Message-ID: <510883.patch.b30db24642b0@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/b30db24642b0c3871c1ab00fbde91c0f71742b04
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to amend this in a previous commit
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index d3a55ec09527..34a8ed691b8c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2884,7 +2884,6 @@ broken-packages:
   - hmatrix-mmap # failure in job https://hydra.nixos.org/build/233233046 at 2023-09-02
   - hmatrix-morpheus # failure in job https://hydra.nixos.org/build/295094280 at 2025-04-22
   - hmatrix-nipals # failure in job https://hydra.nixos.org/build/233197543 at 2023-09-02
-  - hmatrix-quadprogpp # failure in job https://hydra.nixos.org/build/326161220 at 2026-04-12
   - hmatrix-sparse # failure in job https://hydra.nixos.org/build/233224288 at 2023-09-02
   - hmatrix-static # failure in job https://hydra.nixos.org/build/233193039 at 2023-09-02
   - hmatrix-svdlibc # failure in job https://hydra.nixos.org/build/233216875 at 2023-09-02
