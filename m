From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mithril: 0.3.0 -> 0.4.0
Date: Tue, 03 Nov 2026 00:44:24 +0000
Message-ID: <582488.patch.a958e0e99dbb@nixpkgs.nixlore.dev>
In-Reply-To: <582488@nixpkgs.nixlore.dev>
References: <582488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582488/commits/a958e0e99dbb94a8fcf4faf85c26c1ca911d9339
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mithril/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mithril/package.nix b/pkgs/by-name/mi/mithril/package.nix
index 81be5e65c176..2fa4229c59b6 100644
--- a/pkgs/by-name/mi/mithril/package.nix
+++ b/pkgs/by-name/mi/mithril/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mithril";
-  version = "0.3.0";
+  version = "0.4.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nmatt0";
     repo = "mithril";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jiEOuJ3r+PHzRs70pG6DGai5AbRRQio/yT/nsciEcmU=";
+    hash = "sha256-leEvMGh/9lxN0P82ONfhzqs3r9T9SXYB0pddBdnPZKY=";
   };
 
   nativeBuildInputs = [ cmake ];
