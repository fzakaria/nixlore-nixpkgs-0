From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] powershell: 7.6.9 -> 7.7.0
Date: Sun, 06 Dec 2026 17:28:33 +0000
Message-ID: <598381.patch.fdc2e24e32b5@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/fdc2e24e32b5e67a20b6823c1dff925ff6ceaea4
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powershell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index 226783e80a7c..44dcf00376bb 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "powershell";
-  version = "7.6.9";
+  version = "7.7.0";
 
   src =
     passthru.sources.${stdenv.hostPlatform.system}
@@ -96,15 +96,15 @@ stdenv.mkDerivation rec {
     sources = {
       aarch64-darwin = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-osx-arm64.tar.gz";
-        hash = "sha256-ocfpisQD2kvlunXBxYVa8nLed4epHUeMQmdGb+WPwa8=";
+        hash = "sha256-dkSfB48wGT/OnN9mELd/2hT0Ikyvy98jAkXsDaue8Q0=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-arm64.tar.gz";
-        hash = "sha256-AuuZka9EfH5/6IGs3hlZYa/Tl8QLjrHCs4VrhOwthfI=";
+        hash = "sha256-5ZyJd26qWXkNRLPt0UJ3Q1Ilqwi252A3YxAbid6D2TU=";
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-x64.tar.gz";
-        hash = "sha256-HabW1gNdZR8g5w3e58TBWsari5+0DukiQNkSY/KKiEs=";
+        hash = "sha256-yJ2caC0sQD3+cm89+UjjWWdSNaW9b6tTV3beaXKcoMs=";
       };
     };
     tests.version = testers.testVersion {
