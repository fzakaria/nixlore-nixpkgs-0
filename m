From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yosys: 0.70 -> 0.71
Date: Thu, 12 Nov 2026 20:15:32 +0000
Message-ID: <587356.patch.597e7b330d78@nixpkgs.nixlore.dev>
In-Reply-To: <587356@nixpkgs.nixlore.dev>
References: <587356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587356/commits/597e7b330d7896e4adf7d3a8f1556a1a99c31553
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 87ee160919e8..102d0f49dbac 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -79,7 +79,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yosys";
-  version = "0.70";
+  version = "0.71";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "yosys";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-MVurTpkYol4kqCP5XV+VpRxyEEnNSH63JDNQP6MbeAQ=";
+    hash = "sha256-QURMzxiADHu0FDygmfHYHyS4ueZFyCTnxVjn4a5OSCo=";
   };
 
   postPatch = ''
