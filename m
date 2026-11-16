From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] haskellPackages: actually merge
Date: Mon, 16 Nov 2026 08:24:05 +0000
Message-ID: <588926.patch.c31a5534f24f@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/c31a5534f24fe40accc4b4f3eb162d9326ae8191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index f7a34a6373c4..fa1897d03021 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -340196,12 +340196,8 @@ self: {
       description = "A standard library for Haskell as an alternative to rio";
       license = lib.meta.getLicenseFromSpdxId "Apache-2.0";
       hydraPlatforms = lib.platforms.none;
-<<<<<<< HEAD
       mainProgram = "example-anomaly-monitor";
-||||||| 0b906ddd3fe2
-=======
       maintainers = [ lib.maintainers.ncaq ];
->>>>>>> origin/staging-next
       broken = true;
     }
   ) { };
