From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discordo: 0-unstable-2026-08-18 -> 0-unstable-2026-11-17
Date: Thu, 12 Nov 2026 12:47:58 +0000
Message-ID: <587180.patch.e7104ee5c5be@nixpkgs.nixlore.dev>
In-Reply-To: <587180@nixpkgs.nixlore.dev>
References: <587180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587180/commits/e7104ee5c5be78ce6f2d372a20d6fa4259abd8d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discordo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
index 299ced000089..709cfa6dac75 100644
--- a/pkgs/by-name/di/discordo/package.nix
+++ b/pkgs/by-name/di/discordo/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "discordo";
-  version = "0-unstable-2026-08-18";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "ayn2op";
     repo = "discordo";
-    rev = "26dc8cf7481db8fbf3da0e62fceea4aa36aaf1bf";
-    hash = "sha256-XIInSkAgSuKSpDsCyDwQD0KDtOnDZEWbbKVf10s+x7Q=";
+    rev = "976d7584f1a9db706c4304eba0d2b1782ffc4450";
+    hash = "sha256-RlK4+Fq5hfM1YqTRDjd+daHBbuyD3GvuXYeuJehIRSs=";
   };
 
-  vendorHash = "sha256-z9Hv3PqaR2XtDtsCqNR/zlZ5P2Olss83JeeC1UrTPBE=";
+  vendorHash = "sha256-7M1jZvuhT58TwcXe78TOuwWh6yRIfmcGgP+2P8ssv2A=";
 
   env.CGO_ENABLED = 1;
 
