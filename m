From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cachix, hercules-ci-agent: bump nix_2_31 -> nix_2_34
Date: Wed, 14 Oct 2026 08:09:41 +0000
Message-ID: <573928.patch.7c8adf2b5a83@nixpkgs.nixlore.dev>
In-Reply-To: <573928@nixpkgs.nixlore.dev>
References: <573928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573928/commits/7c8adf2b5a8349b17cc112f28c62c1b4bca01e54
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 4e2f8da62ee2..3cd77153be21 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1857,7 +1857,7 @@ builtins.intersectAttrs super {
     overrideCabal
       (old: {
         passthru = old.passthru or { } // {
-          nixPackage = pkgs.nixVersions.nix_2_31;
+          nixPackage = pkgs.nixVersions.nix_2_34;
         };
       })
       (
