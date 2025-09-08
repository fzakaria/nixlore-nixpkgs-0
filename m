From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "haskell/broken.yaml: remove left-overs"
Date: Mon, 08 Sep 2025 11:14:25 +0000
Message-ID: <441179.patch.b5a41bcaf6a2@nixpkgs.nixlore.dev>
In-Reply-To: <441179@nixpkgs.nixlore.dev>
References: <441179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441179/commits/b5a41bcaf6a20d59729c5512583ae53c2e59588f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 88b014f3ae8247c42b18820c9eda31cc3c0ad161.

While these packages are not accessible via hackage's UI or API, they
still appear in the snapshot and now cause failed builds. They need to
be fully removed (excluded) once that's possible with hackage2nix.
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 6f0e81e83c44..b6e6c7f303df 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -820,6 +820,7 @@ broken-packages:
   - clash-lib-hedgehog # failure in job https://hydra.nixos.org/build/295122808 at 2025-04-22
   - clash-multisignal # failure in job https://hydra.nixos.org/build/273463331 at 2024-10-01
   - clash-prelude-quickcheck # failure in job https://hydra.nixos.org/build/273453747 at 2024-10-01
+  - Clash-Royale-Hack-Cheats # failure in job https://hydra.nixos.org/build/233216034 at 2023-09-02
   - clash-systemverilog # failure in job https://hydra.nixos.org/build/273453889 at 2024-10-01
   - clash-verilog # failure in job https://hydra.nixos.org/build/273466517 at 2024-10-01
   - clash-vhdl # failure in job https://hydra.nixos.org/build/273460098 at 2024-10-01
@@ -1520,6 +1521,7 @@ broken-packages:
   - ehs # failure in job https://hydra.nixos.org/build/233234594 at 2023-09-02
   - eibd-client-simple # failure in job https://hydra.nixos.org/build/233225416 at 2023-09-02
   - eigen # failure in job https://hydra.nixos.org/build/233204115 at 2023-09-02
+  - Eight-Ball-Pool-Hack-Cheats # failure in job https://hydra.nixos.org/build/233211937 at 2023-09-02
   - eio # failure in job https://hydra.nixos.org/build/233256103 at 2023-09-02
   - either-both # failure in job https://hydra.nixos.org/build/252717090 at 2024-03-16
   - either-unwrap # failure in job https://hydra.nixos.org/build/233254495 at 2023-09-02
@@ -1685,6 +1687,7 @@ broken-packages:
   - ez3 # failure in job https://hydra.nixos.org/build/233233362 at 2023-09-02
   - f-algebra-gen # failure in job https://hydra.nixos.org/build/233194303 at 2023-09-02
   - f-ree-hack-cheats-free-v-bucks-generator # failure in job https://hydra.nixos.org/build/233225159 at 2023-09-02
+  - Facebook-Password-Hacker-Online-Latest-Version # failure in job https://hydra.nixos.org/build/233194533 at 2023-09-02
   - faceted # failure in job https://hydra.nixos.org/build/233231120 at 2023-09-02
   - factory # failure in job https://hydra.nixos.org/build/233222084 at 2023-09-02
   - facts # failure in job https://hydra.nixos.org/build/233194410 at 2023-09-02
@@ -1855,6 +1858,7 @@ broken-packages:
   - formattable # failure in job https://hydra.nixos.org/build/233230195 at 2023-09-02
   - forml # failure in job https://hydra.nixos.org/build/295093386 at 2025-04-22
   - formura # failure in job https://hydra.nixos.org/build/233193674 at 2023-09-02
+  - Fortnite-Hack-Cheats-Free-V-Bucks-Generator # failure in job https://hydra.nixos.org/build/233233147 at 2023-09-02
   - fortran-src-extras # failure in job https://hydra.nixos.org/build/295093418 at 2025-04-22
   - fortran-vars # failure in job https://hydra.nixos.org/build/233257719 at 2023-09-02
   - fortytwo # failure in job https://hydra.nixos.org/build/233209552 at 2023-09-02
@@ -1881,6 +1885,7 @@ broken-packages:
   - free-theorems-counterexamples # failure in job https://hydra.nixos.org/build/233231989 at 2023-09-02
   - free-theorems-seq # failure in job https://hydra.nixos.org/build/233207326 at 2023-09-02
   - free-theorems-webui # failure in job https://hydra.nixos.org/build/233255034 at 2023-09-02
+  - free-v-bucks-generator-no-survey # failure in job https://hydra.nixos.org/build/233208419 at 2023-09-02
   - free-v-bucks-generator-ps4-no-survey # failure in job https://hydra.nixos.org/build/233190747 at 2023-09-02
   - free-vector-spaces # failure in job https://hydra.nixos.org/build/299137660 at 2025-06-23
   - freenect # failure in job https://hydra.nixos.org/build/233196105 at 2023-09-02
@@ -3903,6 +3908,7 @@ broken-packages:
   - mmsyn6ukr-array # failure in job https://hydra.nixos.org/build/233212068 at 2023-09-02
   - mmtf # failure in job https://hydra.nixos.org/build/233190851 at 2023-09-02
   - mmtl # failure in job https://hydra.nixos.org/build/233235862 at 2023-09-02
+  - Mobile-Legends-Hack-Cheats # failure in job https://hydra.nixos.org/build/233194849 at 2023-09-02
   - mock-httpd # failure in job https://hydra.nixos.org/build/233191481 at 2023-09-02
   - mockazo # failure in job https://hydra.nixos.org/build/233234923 at 2023-09-02
   - modbus-tcp # failure in job https://hydra.nixos.org/build/233230661 at 2023-09-02
@@ -4065,6 +4071,7 @@ broken-packages:
   - mxnet # failure in job https://hydra.nixos.org/build/233212365 at 2023-09-02
   - mxnet-nnvm # failure in job https://hydra.nixos.org/build/233236073 at 2023-09-02
   - my-package-testing # failure in job https://hydra.nixos.org/build/233201843 at 2023-09-02
+  - my-test-docs # failure in job https://hydra.nixos.org/build/233191840 at 2023-09-02
   - myanimelist-export # failure in job https://hydra.nixos.org/build/233255510 at 2023-09-02
   - myo # failure in job https://hydra.nixos.org/build/233251998 at 2023-09-02
   - MyPrimes # failure in job https://hydra.nixos.org/build/233247934 at 2023-09-02
@@ -6291,6 +6298,7 @@ broken-packages:
   - tropical-geometry # failure in job https://hydra.nixos.org/build/234465815 at 2023-09-13
   - trust-chain # failure in job https://hydra.nixos.org/build/233252622 at 2023-09-02
   - tsession # failure in job https://hydra.nixos.org/build/233259005 at 2023-09-02
+  - tslib # failure in job https://hydra.nixos.org/build/233225813 at 2023-09-02
   - tsp-viz # failure in job https://hydra.nixos.org/build/234446818 at 2023-09-13
   - tsparse # failure in job https://hydra.nixos.org/build/233195941 at 2023-09-02
   - tsuntsun # failure in job https://hydra.nixos.org/build/233259481 at 2023-09-02
