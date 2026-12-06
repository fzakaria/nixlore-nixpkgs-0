From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridline: 0.7.8 -> 0.7.9
Date: Sun, 06 Dec 2026 16:05:44 +0000
Message-ID: <598355.patch.c5da7255a29f@nixpkgs.nixlore.dev>
In-Reply-To: <598355@nixpkgs.nixlore.dev>
References: <598355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598355/commits/c5da7255a29f75f5a06f0d3650bb268b33c55f50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gridline/package.nix b/pkgs/by-name/gr/gridline/package.nix
index e67c82fa50ea..6104efa7cef9 100644
--- a/pkgs/by-name/gr/gridline/package.nix
+++ b/pkgs/by-name/gr/gridline/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gridline";
-  version = "0.7.8";
+  version = "0.7.9";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lolitemaultes";
     repo = "Gridline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SrAr6+UzeHiIjTOwwnEZiVc+i0lLxuzJDMl+Eb9jS2o=";
+    hash = "sha256-MTBOW+jFQoIdaPtzX5ALSOkZY/Mn+UC/F2qWdtZkUGU=";
   };
 
   nativeBuildInputs = [
