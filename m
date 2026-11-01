From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridcoin-researchd: 5.5.1.0 -> 5.5.2.0
Date: Sun, 01 Nov 2026 14:30:02 +0000
Message-ID: <581782.patch.71f16a16d029@nixpkgs.nixlore.dev>
In-Reply-To: <581782@nixpkgs.nixlore.dev>
References: <581782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581782/commits/71f16a16d029894a5d4cf18648e014bb2893df31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridcoin-research/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gridcoin-research/package.nix b/pkgs/by-name/gr/gridcoin-research/package.nix
index 0b64bee32afc..1b05097e683d 100644
--- a/pkgs/by-name/gr/gridcoin-research/package.nix
+++ b/pkgs/by-name/gr/gridcoin-research/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if withGui then "gridcoin-research" else "gridcoin-researchd";
-  version = "5.5.1.0";
+  version = "5.5.2.0";
 
   src = fetchFromGitHub {
     owner = "gridcoin-community";
     repo = "Gridcoin-Research";
     tag = "${finalAttrs.version}";
-    hash = "sha256-J9/RigGEjd5lAJeWTOFlOE50Ak0/YS/I3Agd3XNA3uw=";
+    hash = "sha256-soqzhKI04/zaAWPzn8eRx1wEW5sh3PIfO6jv+/cdfYs=";
   };
 
   strictDeps = true;
