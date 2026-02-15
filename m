From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabigor: 2.0.1 -> 2.1.0
Date: Sun, 15 Feb 2026 16:05:08 +0000
Message-ID: <490727.patch.5c84b06e7d54@nixpkgs.nixlore.dev>
In-Reply-To: <490727@nixpkgs.nixlore.dev>
References: <490727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490727/commits/5c84b06e7d54dae6514b787be145029b42088a8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabigor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metabigor/package.nix b/pkgs/by-name/me/metabigor/package.nix
index a51ca3c49e5d..d72792a11a66 100644
--- a/pkgs/by-name/me/metabigor/package.nix
+++ b/pkgs/by-name/me/metabigor/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "metabigor";
-  version = "2.0.1";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "j3ssie";
     repo = "metabigor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3bIU1eVsVhXEazcvlhTbuBLBSdjTxEuO2SXjdcUUyNs=";
+    hash = "sha256-sFrcre4S2VTmKFzBLCkFXLr+HW/WZ0XhMEFl7N1WgOA=";
   };
 
-  vendorHash = "sha256-PGUOTEFcOL1pG+itTp9ce1qW+1V6hts8jKpA0E8orDk=";
+  vendorHash = "sha256-GN069be+ZUXBA0d8Mq4ffgTM8JHlDhlVZCw2AyAxVHw=";
 
   ldflags = [
     "-w"
