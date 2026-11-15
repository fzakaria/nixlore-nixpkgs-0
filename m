From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripwire: 0.6.9 -> 0.6.10
Date: Sun, 15 Nov 2026 05:22:32 +0000
Message-ID: <588474.patch.15be8055da1a@nixpkgs.nixlore.dev>
In-Reply-To: <588474@nixpkgs.nixlore.dev>
References: <588474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588474/commits/15be8055da1a4bad0bd0f10e465b2b1bb3abede2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripwire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
index 5481293e30d6..1ef11c9041ee 100644
--- a/pkgs/by-name/ri/ripwire/package.nix
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripwire";
-  version = "0.6.9";
+  version = "0.6.10";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "redhat-et";
     repo = "ripwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SvV3698FRFVf+6eaSmCGXcTNasxeFfI8KFm+JMshri0=";
+    hash = "sha256-vvOEqwRIgXM/HeoDsCnvdxH+h2zvAokjuHxl7z2ET/w=";
   };
 
   # Unvendor tree-sitter
