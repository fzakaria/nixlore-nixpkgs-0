From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocmPackages: don't set build{Tests,Benchmarks}=false in scope
Date: Wed, 05 Nov 2025 03:44:13 +0000
Message-ID: <458711.patch.f9864971a4c6@nixpkgs.nixlore.dev>
In-Reply-To: <458711@nixpkgs.nixlore.dev>
References: <458711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458711/commits/f9864971a4c6b7fc1638db60cc02dcd928ff2209
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/default.nix b/pkgs/development/rocm-modules/6/default.nix
index 6654bafef12d..44454b36958a 100644
--- a/pkgs/development/rocm-modules/6/default.nix
+++ b/pkgs/development/rocm-modules/6/default.nix
@@ -26,8 +26,6 @@ let
     {
       inherit rocmClangStdenv;
       stdenv = rocmClangStdenv;
-      buildTests = false;
-      buildBenchmarks = false;
 
       rocmUpdateScript = self.callPackage ./update.nix { };
 
