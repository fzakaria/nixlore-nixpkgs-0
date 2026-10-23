From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powershell: 7.6.7 -> 7.6.8
Date: Fri, 23 Oct 2026 22:08:15 +0000
Message-ID: <578071.patch.ab6530723ecc@nixpkgs.nixlore.dev>
In-Reply-To: <578071@nixpkgs.nixlore.dev>
References: <578071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578071/commits/ab6530723ecc4b5ec6c679222c350ef3d37a7b45
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powershell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index ef55c305e36d..7d8d6168d7aa 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "powershell";
-  version = "7.6.7";
+  version = "7.6.8";
 
   src =
     passthru.sources.${stdenv.hostPlatform.system}
@@ -96,15 +96,15 @@ stdenv.mkDerivation rec {
     sources = {
       aarch64-darwin = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-osx-arm64.tar.gz";
-        hash = "sha256-UN3pm7Bmray7mnSBgtCeub7/JRGdw7EuhchLa2scXak=";
+        hash = "sha256-wWo/Qzlmxv1anIpmCpXJLLXbxLGBNBZQHRujDKFg2jI=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-arm64.tar.gz";
-        hash = "sha256-ukZe/fsJhMHF3F7Z6wt5p+kaG1LEX5k3cFjAZZuE0/E=";
+        hash = "sha256-MXngf9mPAm05xzDry3Ym0HGqwzUbFx3aE/nzjZnvzvA=";
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-x64.tar.gz";
-        hash = "sha256-aJb546awo1S/Rwg1qW2nbS+AHNUNzwR618RWO/k79DE=";
+        hash = "sha256-WREuOK2DNQ5PbcAZWVPGa1kmeS8wDKLnaRuCQuehbn8=";
       };
     };
     tests.version = testers.testVersion {
