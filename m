From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimir: 3.2.4 -> 3.2.6
Date: Thu, 19 Nov 2026 02:37:02 +0000
Message-ID: <590203.patch.bfb768e61689@nixpkgs.nixlore.dev>
In-Reply-To: <590203@nixpkgs.nixlore.dev>
References: <590203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590203/commits/bfb768e616899f3078d61619c92e7e0382f2d067
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
index 1fe689a11469..557d61a97834 100644
--- a/pkgs/by-name/mi/mimir/package.nix
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "mimir";
-  version = "3.2.4";
+  version = "3.2.6";
 
   src = fetchFromGitHub {
     rev = "mimir-${finalAttrs.version}";
     owner = "grafana";
     repo = "mimir";
-    hash = "sha256-BDyOhsx+uHCRRhRkScSkGkS4b4tPgJUKIon/TSswzgs=";
+    hash = "sha256-aGMoZj1lKY5w8x//jIL72YSU/Lhc/FvxNvB1Rbkhy3c=";
   };
 
   vendorHash = null;
