From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocmPackages.clr: add gfx1103 (RDNA 3 iGPU, Radeon 780M) to gpuTargets
Date: Wed, 29 Apr 2026 13:14:38 +0000
Message-ID: <514731.patch.6358a7ae117e@nixpkgs.nixlore.dev>
In-Reply-To: <514731@nixpkgs.nixlore.dev>
References: <514731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514731/commits/6358a7ae117e4f8c8bc71da9f569559356a10bb7
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/clr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocm-modules/clr/default.nix b/pkgs/development/rocm-modules/clr/default.nix
index ef955c4dd083..967519eac845 100644
--- a/pkgs/development/rocm-modules/clr/default.nix
+++ b/pkgs/development/rocm-modules/clr/default.nix
@@ -247,10 +247,12 @@ stdenv.mkDerivation (finalAttrs: {
       "1010"
       # "10-3-generic"
       "1030" # W6800, various Radeon cards
+      # 1100 through 1103 = RDNA3
       # "11-generic" # will handle 7600, hopefully ryzen AI series iGPUs
       "1100"
       "1101"
       "1102"
+      "1103" # RDNA3 iGPU like Radeon 780M
       "1150" # Strix Point
       "1151" # Strix Halo
       # "12-generic"
