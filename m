From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yosys: 0.70 -> 0.71
Date: Sat, 14 Nov 2026 20:56:37 +0000
Message-ID: <588345.patch.520d5be562e4@nixpkgs.nixlore.dev>
In-Reply-To: <588345@nixpkgs.nixlore.dev>
References: <588345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588345/commits/520d5be562e44c25552293db6fad38e9488bd332
X-GitHub-Login: r-ryantm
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
