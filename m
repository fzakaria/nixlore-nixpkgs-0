From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unparam: 0-unstable-2025-03-01 -> 0-unstable-2026-11-02
Date: Wed, 25 Nov 2026 09:07:35 +0000
Message-ID: <592944.patch.c48806414377@nixpkgs.nixlore.dev>
In-Reply-To: <592944@nixpkgs.nixlore.dev>
References: <592944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592944/commits/c48806414377811ef4bdda937c8c35bc7e2d1f66
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/un/unparam/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unparam/package.nix b/pkgs/by-name/un/unparam/package.nix
index 67ef180c6456..a078346915c0 100644
--- a/pkgs/by-name/un/unparam/package.nix
+++ b/pkgs/by-name/un/unparam/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule {
   pname = "unparam";
-  version = "0-unstable-2025-03-01";
+  version = "0-unstable-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "mvdan";
     repo = "unparam";
-    rev = "0df0534333a487d07b143c1b2c2e0046671d2d63";
-    hash = "sha256-k/BgHvjB3fXz4CWTHRFja/EiGlof/c80jhRb91FaINs=";
+    rev = "394cd0a56cd513bd0494ee5c8fca9672653b183d";
+    hash = "sha256-TDDofymP/5kbzTKcSCh8Ez9KSD6Z/LQR88Eq5CmYmeo=";
   };
 
-  vendorHash = "sha256-Q7q0NZgofxChaSpYL5dS4NDadwfrXlLtkG/F7tGJuhA=";
+  vendorHash = "sha256-txYjynxJzaXd6vUgc0rh4kj7+bq1BArqm+dz9b4oKFI=";
 
   subPackages = [ "." ];
 
