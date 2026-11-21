From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] ghc-exactprint: add version 1.14.4.0 to the package set
Date: Sat, 21 Nov 2026 12:32:47 +0000
Message-ID: <591265.patch.e50e4b52865b@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/e50e4b52865b066a1b7f9f3e8ca9f812e3156052
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ghc-exactprint_1_14_4_0 attribute comes from the normal update process. The
new version is on Hackage already. I did not want to take the full package set
update in this PR, though, because there are many changes that trigger a
complete rebuild of the entire package set and this makes it pretty hard to
test my modifications.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index c128716bb56f..710176700f0f 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -272482,7 +272482,7 @@ self: {
     }
   ) { };
 
-  ghc-exactprint_1_14_3_0 = callPackage (
+  ghc-exactprint_1_14_4_0 = callPackage (
     {
       mkDerivation,
       base,
@@ -272495,8 +272495,8 @@ self: {
     }:
     mkDerivation {
       pname = "ghc-exactprint";
-      version = "1.14.3.0";
-      sha256 = "11kmxnlrs3axz2bsnhxdljhc6pg1pfdbwb53lpklzqrssbrnw6p6";
+      version = "1.14.4.0";
+      sha256 = "0s504pwqd5h488v9gp5sfwk0y0r89myr83vlmcs8cjhbnq5hkfb4";
       isLibrary = true;
       isExecutable = true;
       libraryHaskellDepends = [
