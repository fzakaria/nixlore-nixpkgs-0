From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] OWNERS: add rocm team to rocm-modules
Date: Sat, 20 Sep 2025 18:47:06 +0000
Message-ID: <444734.patch.329438685d87@nixpkgs.nixlore.dev>
In-Reply-To: <444734@nixpkgs.nixlore.dev>
References: <444734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444734/commits/329438685d87b645e132629a0baac58c2c1b2821
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 65fca06c3879..4ea0bf909afc 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -190,6 +190,9 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /pkgs/top-level/release-cuda.nix              @NixOS/cuda-maintainers
 /pkgs/development/cuda-modules                @NixOS/cuda-maintainers
 
+# ROCm
+/pkgs/development/rocm-modules                @NixOS/rocm
+
 # Haskell
 /doc/languages-frameworks/haskell.section.md  @sternenseemann @maralorn @wolfgangwalther
 /maintainers/scripts/haskell                  @sternenseemann @maralorn @wolfgangwalther
