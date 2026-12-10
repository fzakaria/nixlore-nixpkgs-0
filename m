From: "Stepan Samutichev" <stepan@objev.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powershell: 7.7.0 -> 7.7.1
Date: Thu, 10 Dec 2026 20:42:29 +0000
Message-ID: <600492.patch.75c6241bf68c@nixpkgs.nixlore.dev>
In-Reply-To: <600492@nixpkgs.nixlore.dev>
References: <600492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600492/commits/75c6241bf68c7aa5469a3ede85c2fabb0cb1f428
X-GitHub-Login: cfgrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powershell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index 44dcf00376bb..9d67a61956e1 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "powershell";
-  version = "7.7.0";
+  version = "7.7.1";
 
   src =
     passthru.sources.${stdenv.hostPlatform.system}
@@ -96,15 +96,15 @@ stdenv.mkDerivation rec {
     sources = {
       aarch64-darwin = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-osx-arm64.tar.gz";
-        hash = "sha256-dkSfB48wGT/OnN9mELd/2hT0Ikyvy98jAkXsDaue8Q0=";
+        hash = "sha256-P1LfqSRgQcBU9QFPQ2YuCCPCWtSg5hQByHitFbeGPic=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-arm64.tar.gz";
-        hash = "sha256-5ZyJd26qWXkNRLPt0UJ3Q1Ilqwi252A3YxAbid6D2TU=";
+        hash = "sha256-5AbTKe3+wKfBS5es/OacWDZaTHCci2gvG09xwJiNjqE=";
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-x64.tar.gz";
-        hash = "sha256-yJ2caC0sQD3+cm89+UjjWWdSNaW9b6tTV3beaXKcoMs=";
+        hash = "sha256-plqMgeUdvE1PSSxzewoMY1REEHdIv7RwsEgZky3eees=";
       };
     };
     tests.version = testers.testVersion {
