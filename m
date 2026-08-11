From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dutctl: 1.0.0-alpha.1-unstable-2026-07-29 -> 1.0.0-alpha.1-unstable-2026-08-06
Date: Tue, 11 Aug 2026 19:40:55 +0000
Message-ID: <551588.patch.34e1b14e37b5@nixpkgs.nixlore.dev>
In-Reply-To: <551588@nixpkgs.nixlore.dev>
References: <551588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551588/commits/34e1b14e37b5b010d080e5e0b5832f1e1b4463ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dutctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dutctl/package.nix b/pkgs/by-name/du/dutctl/package.nix
index cb3855e1c448..ec09f7e4a163 100644
--- a/pkgs/by-name/du/dutctl/package.nix
+++ b/pkgs/by-name/du/dutctl/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dutctl";
-  version = "1.0.0-alpha.1-unstable-2026-07-29";
+  version = "1.0.0-alpha.1-unstable-2026-08-06";
 
   src = fetchFromGitHub {
     owner = "BlindspotSoftware";
     repo = "dutctl";
-    rev = "3021a5295fe81b90415c339bb3c0ae384362b5ac";
-    hash = "sha256-wgPGhUEwbB2UGNMW03KqEcgeM3a6ytVGtQrLWNyU89Y=";
+    rev = "06d7001b594fffba9f964b1fdc74a253913c42e9";
+    hash = "sha256-eiAza1ivdxZBnbCVOBtMmgRlbLZcqSttGDbYkHO/zRw=";
   };
 
   vendorHash = "sha256-2Y2+ytXm17LQHulod8QIXtvAOaCMNrqj83PGbb78Uqg=";
