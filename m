From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] rocmPackages.rocmlir: remove unneeded git dependency
Date: Sun, 21 Sep 2025 05:21:44 +0000
Message-ID: <444860.patch.5aad54041274@nixpkgs.nixlore.dev>
In-Reply-To: <444860@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860/commits/5aad54041274aea281ff8e745cb1a2ee040118a6
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocmlir/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocmlir/default.nix b/pkgs/development/rocm-modules/6/rocmlir/default.nix
index 281b75f76814..cc2b298f6ce1 100644
--- a/pkgs/development/rocm-modules/6/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/6/rocmlir/default.nix
@@ -6,7 +6,6 @@
   cmake,
   rocm-cmake,
   clr,
-  git,
   libxml2,
   libedit,
   zstd,
@@ -64,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    git
     libxml2
     libedit
   ];
