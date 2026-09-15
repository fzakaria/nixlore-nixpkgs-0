From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalanchego: 1.14.2 -> 1.15.3
Date: Tue, 15 Sep 2026 10:47:43 +0000
Message-ID: <563539.patch.ac90d3f3b1d9@nixpkgs.nixlore.dev>
In-Reply-To: <563539@nixpkgs.nixlore.dev>
References: <563539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563539/commits/ac90d3f3b1d96ad7fec1b5d96eaf3cee1b4c8f8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanchego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 9c942675c085..2b76d965d973 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -7,19 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "avalanchego";
-  version = "1.14.2";
+  version = "1.15.3";
 
   src = fetchFromGitHub {
     owner = "ava-labs";
     repo = "avalanchego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W2doc8jwSzYpM+K74UONAkUun6tPhPJ0yCJ1a3J71IQ=";
+    hash = "sha256-4rJ5k9T45+L7AHqLpbesXYsipLmZ8q+5QZyNzd7a6+w=";
   };
 
   # https://github.com/golang/go/issues/57529
   proxyVendor = true;
 
-  vendorHash = "sha256-frp74RENkkE3IFTCQvjZI+DNnv9vIKvcKvO/59vEpPI=";
+  vendorHash = "sha256-JY/t5+Rc2DCFKwaV5YkYQArppIsv+XBqtZeg4+CH+yU=";
 
   subPackages = [ "main" ];
 
