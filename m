From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.140.06880 -> 1.143.17183
Date: Mon, 26 Oct 2026 14:32:29 +0000
Message-ID: <579249.patch.ff9926a3d9a6@nixpkgs.nixlore.dev>
In-Reply-To: <579249@nixpkgs.nixlore.dev>
References: <579249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579249/commits/ff9926a3d9a685230bac2b7d2d3a29288ac19e39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index caf5cb786ffe..c6440385c52b 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -26,11 +26,11 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-YSI7dPnkCDQRcxHsQXfLOG0JuEwark+eZ0yWWAVpzvM=";
-      aarch64-linux = "sha256-pXvg1Sit99ZQgxjjfb2YLWlb+RUB4yTDfpfhHVs3WBE=";
-      aarch64-darwin = "sha256-OguhoTttdD95/8IL69ei74urK0DlS8yA+uEj2p7VUuA=";
-      loongarch64-linux = "sha256-udOyUGFJWI4JHiMhdifLbJ6riYY84MRaxFEv1C+IxzU=";
-      riscv64-linux = "sha256-9gtdz2kuA7DXw69bDXjcZIhpJrckCysrVmBaRIR60ww=";
+      x86_64-linux = "sha256-sRPHzFViTwd5/hlBabtsBJeFv6rCAzyEuKTaaERdcq8=";
+      aarch64-linux = "sha256-Vw/RlH+Ve73BGxZLaaCm2LsRc+RH+urA26XQHMm/6gY=";
+      aarch64-darwin = "sha256-sxygnYGH3Ujgd8E8o5sBryNFgv6PUBWpGOPJhcx2Qn4=";
+      loongarch64-linux = "sha256-OZeDFdEQ82GtEBexrlVBeSyLGgG5aaqUXosYUf0jayc=";
+      riscv64-linux = "sha256-KhWW83fWg2p5cw9rk+HHD4q1P7Szuop+xUCa/K5Gc7o=";
     }
     .${system} or throwSystem;
 
@@ -41,8 +41,8 @@ buildVscode rec {
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.140.06880";
-  vscodeVersion = "1.140.0";
+  version = "1.143.17183";
+  vscodeVersion = "1.143.1";
   pname = "vscodium";
 
   executableName = "codium";
