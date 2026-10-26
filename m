From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powershell: 7.6.8 -> 7.6.9
Date: Mon, 26 Oct 2026 21:32:21 +0000
Message-ID: <579400.patch.0658bcb9adde@nixpkgs.nixlore.dev>
In-Reply-To: <579400@nixpkgs.nixlore.dev>
References: <579400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579400/commits/0658bcb9adde089ccbb22627de5b0bf68cb6eebd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powershell/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/powershell/package.nix b/pkgs/by-name/po/powershell/package.nix
index 7d8d6168d7aa..226783e80a7c 100644
--- a/pkgs/by-name/po/powershell/package.nix
+++ b/pkgs/by-name/po/powershell/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "powershell";
-  version = "7.6.8";
+  version = "7.6.9";
 
   src =
     passthru.sources.${stdenv.hostPlatform.system}
@@ -96,15 +96,15 @@ stdenv.mkDerivation rec {
     sources = {
       aarch64-darwin = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-osx-arm64.tar.gz";
-        hash = "sha256-wWo/Qzlmxv1anIpmCpXJLLXbxLGBNBZQHRujDKFg2jI=";
+        hash = "sha256-ocfpisQD2kvlunXBxYVa8nLed4epHUeMQmdGb+WPwa8=";
       };
       aarch64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-arm64.tar.gz";
-        hash = "sha256-MXngf9mPAm05xzDry3Ym0HGqwzUbFx3aE/nzjZnvzvA=";
+        hash = "sha256-AuuZka9EfH5/6IGs3hlZYa/Tl8QLjrHCs4VrhOwthfI=";
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/PowerShell/PowerShell/releases/download/v${version}/powershell-${version}-linux-x64.tar.gz";
-        hash = "sha256-WREuOK2DNQ5PbcAZWVPGa1kmeS8wDKLnaRuCQuehbn8=";
+        hash = "sha256-HabW1gNdZR8g5w3e58TBWsari5+0DukiQNkSY/KKiEs=";
       };
     };
     tests.version = testers.testVersion {
