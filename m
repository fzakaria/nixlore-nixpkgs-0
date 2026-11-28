From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beekeeper-studio: 6.3.0 -> 6.3.3
Date: Sat, 28 Nov 2026 15:33:12 +0000
Message-ID: <594608.patch.6d9edb0d5762@nixpkgs.nixlore.dev>
In-Reply-To: <594608@nixpkgs.nixlore.dev>
References: <594608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594608/commits/6d9edb0d57623dae39fc16d30701f213da0d23ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beekeeper-studio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 6651cd99ac8e..c16837f2fcc4 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "beekeeper-studio";
-  version = "6.3.0";
+  version = "6.3.3";
 
   src =
     let
@@ -58,9 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     fetchurl {
       url = "https://github.com/beekeeper-studio/beekeeper-studio/releases/download/v${finalAttrs.version}/${asset}";
       hash = selectSystem {
-        x86_64-linux = "sha256-djlhoGcFSkX+nJKaiDwdbh2TH2YF8+1I3CvnbDclF+0=";
-        aarch64-linux = "sha256-KCoPGyMErQ49oSlZ1pTBHRMDyHnScqITd4SzkwrQdG8=";
-        aarch64-darwin = "sha256-1KW84VuYMzTDCPw1hDSeumwgv+fbaLbJ+DCJsiEVj5A=";
+        x86_64-linux = "sha256-FUFwASCibLgcaaRXDJ9z0pMVVaSKQJ3Ag7xRobY0VFU=";
+        aarch64-linux = "sha256-VEIqS+PIHOezveftexoKMv3DGDKQAVmaT57aWJKnoS4=";
+        aarch64-darwin = "sha256-WsWr/KgVySr5cnIBJJl+f8lrW96/OF7W4VJiyQ0p9CU=";
       };
     };
 
