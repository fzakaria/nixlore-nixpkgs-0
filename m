From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scx-loader: 1.1.3 -> 1.2.0
Date: Sat, 28 Nov 2026 02:47:31 +0000
Message-ID: <594434.patch.a54e75e44524@nixpkgs.nixlore.dev>
In-Reply-To: <594434@nixpkgs.nixlore.dev>
References: <594434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594434/commits/a54e75e445247b05743e79706ac992d027740f29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scx-loader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scx-loader/package.nix b/pkgs/by-name/sc/scx-loader/package.nix
index 6c500a6a444d..18fc7a42b613 100644
--- a/pkgs/by-name/sc/scx-loader/package.nix
+++ b/pkgs/by-name/sc/scx-loader/package.nix
@@ -7,15 +7,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scx-loader";
-  version = "1.1.3";
+  version = "1.2.0";
 
-  cargoHash = "sha256-N2bJBIqledSGxFmJQCBRIH6ZK0aGumGbL7kfrzgl7HI=";
+  cargoHash = "sha256-pRFbFOlJq/P7p6eJteQBEwuqYMreWbxW3bR0/rTBa5Y=";
 
   src = fetchFromGitHub {
     owner = "sched-ext";
     repo = "scx-loader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NbTakrEdk3pundjk554QrUpKTXxQl6I8Y/IgmxjGKuw=";
+    hash = "sha256-E0ktOABrxakMtC8rwO61Jq1M5agcEw21xqNDu3duNwc=";
   };
 
   __structuredAttrs = true;
