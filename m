From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] tests.haskell.setBuildTarget: set to mit
Date: Sat, 04 Oct 2025 14:58:48 +0000
Message-ID: <448555.patch.67af2b0ab3c2@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/67af2b0ab3c2c3584705c2ed73189dd8ff5c11e3
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is part of the nixpkgs code so set it to mit
---
 pkgs/test/haskell/setBuildTarget/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/haskell/setBuildTarget/default.nix b/pkgs/test/haskell/setBuildTarget/default.nix
index 68f9b25dba75..1fd6721d5f33 100644
--- a/pkgs/test/haskell/setBuildTarget/default.nix
+++ b/pkgs/test/haskell/setBuildTarget/default.nix
@@ -15,7 +15,7 @@ let
       isLibrary = false;
       isExecutable = true;
       executableHaskellDepends = [ base ];
-      license = "unknown";
+      license = pkgs.lib.licenses.mit;
     };
 
   drv = haskellPackages.callPackage pkgDef { };
