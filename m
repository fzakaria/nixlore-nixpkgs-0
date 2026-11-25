From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netwatch: 0.39.0 -> 1.0.0
Date: Wed, 25 Nov 2026 06:57:02 +0000
Message-ID: <592863.patch.1f3e9bfb79fa@nixpkgs.nixlore.dev>
In-Reply-To: <592863@nixpkgs.nixlore.dev>
References: <592863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592863/commits/1f3e9bfb79fa3824b8939bb123014eec8a4bc039
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netwatch/package.nix b/pkgs/by-name/ne/netwatch/package.nix
index 21803958d12d..5b9ede7b6e0e 100644
--- a/pkgs/by-name/ne/netwatch/package.nix
+++ b/pkgs/by-name/ne/netwatch/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "netwatch-tui";
-  version = "0.39.0";
+  version = "1.0.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "matthart1983";
     repo = "netwatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ToLWFEf6eD3JU5GBUyLcSZmVNokky0sxeOHAgH1x85I=";
+    hash = "sha256-maPnP4u2WYZ9pqwB5uZ89k41477nAT7aiLNZkzhWCFU=";
   };
 
-  cargoHash = "sha256-iqaLDCnar/bSg4BXyftTx9kHKr4hn5SlPSED28KrpQ0=";
+  cargoHash = "sha256-NG+QRNYORaeFD2aEb2S2+w2Hft2EdrgI23GGU6sul54=";
 
   nativeBuildInputs = [ pkg-config ];
 
