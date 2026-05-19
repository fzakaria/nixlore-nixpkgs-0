From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rathole: update hash
Date: Tue, 19 May 2026 22:17:15 +0000
Message-ID: <522087.patch.3ec4e5c8058d@nixpkgs.nixlore.dev>
In-Reply-To: <522087@nixpkgs.nixlore.dev>
References: <522087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522087/commits/3ec4e5c8058daecf5dd55d57a9ffd7ccd4f1308c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not updated in https://github.com/NixOS/nixpkgs/pull/481598. Oops!
---
 pkgs/by-name/ra/rathole/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rathole/package.nix b/pkgs/by-name/ra/rathole/package.nix
index 9b4c39372831..378092a82707 100644
--- a/pkgs/by-name/ra/rathole/package.nix
+++ b/pkgs/by-name/ra/rathole/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rathole-org";
     repo = "rathole";
     rev = "5a9dd6d939744859af322aeff7fd60f7483a68bc";
-    hash = "sha256-C0/G4JOZ4pTAvcKZhRHsGvlLlwAyWBQ0rMScLvaLSuA=";
+    hash = "sha256-jSwqEJcRv2PwBEY7dV20x9d0GjPb/eZ0w7j1e4YlYH8=";
   };
 
   # Get rid of git dependency on vergen. No reason to require libgit2-sys as
