From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.143.17183 -> 1.143.17232
Date: Sat, 07 Nov 2026 05:55:10 +0000
Message-ID: <584292.patch.d414fbdb17a6@nixpkgs.nixlore.dev>
In-Reply-To: <584292@nixpkgs.nixlore.dev>
References: <584292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584292/commits/d414fbdb17a6b128e28054bb6c5715aacf8fade5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index c6440385c52b..bc8fc709581f 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -26,11 +26,11 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-sRPHzFViTwd5/hlBabtsBJeFv6rCAzyEuKTaaERdcq8=";
-      aarch64-linux = "sha256-Vw/RlH+Ve73BGxZLaaCm2LsRc+RH+urA26XQHMm/6gY=";
-      aarch64-darwin = "sha256-sxygnYGH3Ujgd8E8o5sBryNFgv6PUBWpGOPJhcx2Qn4=";
-      loongarch64-linux = "sha256-OZeDFdEQ82GtEBexrlVBeSyLGgG5aaqUXosYUf0jayc=";
-      riscv64-linux = "sha256-KhWW83fWg2p5cw9rk+HHD4q1P7Szuop+xUCa/K5Gc7o=";
+      x86_64-linux = "sha256-yhiVqgQL2RoJxwnXnqx4YtjBqgI3/cJbUD3uuLzYfv0=";
+      aarch64-linux = "sha256-nycK4kJWGBKs0Cvpz1wTyEjaNZs1Yyet/kS4FalTIwk=";
+      aarch64-darwin = "sha256-rej14Ov0fl6p4keIRPFQxo5D3vGStvi+BdAynSXsCRc=";
+      loongarch64-linux = "sha256-uS7mxUGCxWu6NArM9wgUIjL7H8s3sCXE/oRvG4drAj0=";
+      riscv64-linux = "sha256-r+5jMMCT6AR3oklayzOSbdNXkBSl5nKKty8DHYwz7YE=";
     }
     .${system} or throwSystem;
 
@@ -41,7 +41,7 @@ buildVscode rec {
 
   # Please backport all compatible updates to the stable release.
   # This is important for the extension ecosystem.
-  version = "1.143.17183";
+  version = "1.143.17232";
   vscodeVersion = "1.143.1";
   pname = "vscodium";
 
