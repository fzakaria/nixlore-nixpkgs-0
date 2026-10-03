From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-udr: 1.4.4 -> 1.4.5
Date: Sat, 03 Oct 2026 10:05:18 +0000
Message-ID: <569733.patch.7a0a2010432a@nixpkgs.nixlore.dev>
In-Reply-To: <569733@nixpkgs.nixlore.dev>
References: <569733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569733/commits/7a0a2010432aad2ff7ff53ad4cba0ba0752e94e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-udr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-udr/package.nix b/pkgs/by-name/fr/free5gc-udr/package.nix
index a314bdc0f547..e35f22238805 100644
--- a/pkgs/by-name/fr/free5gc-udr/package.nix
+++ b/pkgs/by-name/fr/free5gc-udr/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-udr";
-  version = "1.4.4";
+  version = "1.4.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "udr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P3uk6qoFHs4IT1PZSi1PToxOkiKPMRLcoShAIpcf1Oo=";
+    hash = "sha256-h0q20ut11aAF3nNN7Yq7MmYiea0DfZ5y9q/Ygb0bozY=";
   };
 
-  vendorHash = "sha256-/cRgN1fB4az0HI2wYPClBJu8m5zC6XHqW+ACWtgbxmU=";
+  vendorHash = "sha256-vDTHS10Ie7qk3RVEfgjd00WukDI6Upn+IGmYmI4MQiE=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
