From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.70.3 -> 1.70.6
Date: Tue, 13 Oct 2026 19:51:52 +0000
Message-ID: <573740.patch.ff5ec75128d1@nixpkgs.nixlore.dev>
In-Reply-To: <573740@nixpkgs.nixlore.dev>
References: <573740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573740/commits/ff5ec75128d1f7a513a1cb00449566df07a66d14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerva/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index 1ac0ce534c60..10f5b3b11a26 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,13 +6,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.70.3";
+  version = "1.70.6";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dMGFARfch6TJ+PDco8WmcbNpsOXWSSc+xOQb4Gic5Tg=";
+    hash = "sha256-uXaWxA0UBrt1Xe66+lIUa2D+dOIQljkP7i1iYrO2r+I=";
   };
 
   vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";
