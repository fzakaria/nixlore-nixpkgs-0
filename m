From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croc: 11.6.6 -> 11.6.8
Date: Sat, 05 Dec 2026 06:25:17 +0000
Message-ID: <597819.patch.82f569280f88@nixpkgs.nixlore.dev>
In-Reply-To: <597819@nixpkgs.nixlore.dev>
References: <597819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597819/commits/82f569280f883bb0bfbefda9a3fe74eb362ce83f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 5503d850524b..99ceb1077aa4 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "croc";
-  version = "11.6.6";
+  version = "11.6.8";
 
   src = fetchFromGitHub {
     owner = "schollz";
     repo = "croc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-aCBep/dWc8KpcYdUCD3A51UzxkhaFXozww2MQw4sQfs=";
+    hash = "sha256-X9BCzMoMSb3tBdVtcFDkcyjB3FfW6/nXA81m0iVXamY=";
   };
 
-  vendorHash = "sha256-OSRwrFFGZysNkudqJH8bs3P6FibRSgEGGx4GlfkO04Q=";
+  vendorHash = "sha256-LTP3yEvofb82JR3KYjcfPP92HOv1QHseDRljHTCT5dc=";
 
   subPackages = [ "." ];
 
