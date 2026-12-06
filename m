From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hwdata: 0.413 -> 0.414
Date: Sun, 06 Dec 2026 23:00:53 +0000
Message-ID: <598496.patch.6265897b797c@nixpkgs.nixlore.dev>
In-Reply-To: <598496@nixpkgs.nixlore.dev>
References: <598496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598496/commits/6265897b797c023c19ad5f5e42bba66af3d260d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwdata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hw/hwdata/package.nix b/pkgs/by-name/hw/hwdata/package.nix
index 84fe61a904ac..82560398bdb8 100644
--- a/pkgs/by-name/hw/hwdata/package.nix
+++ b/pkgs/by-name/hw/hwdata/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hwdata";
-  version = "0.413";
+  version = "0.414";
 
   src = fetchFromGitHub {
     owner = "vcrhonek";
     repo = "hwdata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dI+81k2aLuARqK32aWV/UYUuWQSq9UbJ9psNBdt2iUY=";
+    hash = "sha256-6C9F/+JU2n7dbF54mcOCw0b13tcbRvHKIPa2B7/4j20=";
   };
 
   strictDeps = true;
