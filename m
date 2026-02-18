From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/44] i3lock-blur: switch to tag and hash
Date: Wed, 18 Feb 2026 16:33:17 +0000
Message-ID: <491803.patch.5f952285923f@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/5f952285923fc83327cf06e53c2b3b4e5fd4881d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3lock-blur/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/i3/i3lock-blur/package.nix b/pkgs/by-name/i3/i3lock-blur/package.nix
index d0890f0b6a7c..1972ce8ad715 100644
--- a/pkgs/by-name/i3/i3lock-blur/package.nix
+++ b/pkgs/by-name/i3/i3lock-blur/package.nix
@@ -14,8 +14,8 @@ i3lock-color.overrideAttrs (oldAttrs: rec {
   src = fetchFromGitHub {
     owner = "karulont";
     repo = "i3lock-blur";
-    rev = version;
-    sha256 = "sha256-rBQHYVD9rurzTEXrgEnOziOP22D2EePC1+EV9Wi2pa0=";
+    tag = version;
+    hash = "sha256-rBQHYVD9rurzTEXrgEnOziOP22D2EePC1+EV9Wi2pa0=";
   };
 
   patches = [
@@ -24,7 +24,7 @@ i3lock-color.overrideAttrs (oldAttrs: rec {
     (fetchpatch {
       name = "fno-common.patch";
       url = "https://github.com/karulont/i3lock-blur/commit/ec8fe0e7f7d78bf445602ed517efd5c324bb32f7.patch";
-      sha256 = "sha256-0hXUr+ZEB1tpI3xw80/hGzKyeGuna4CQmEvK6t0VBqU=";
+      hash = "sha256-0hXUr+ZEB1tpI3xw80/hGzKyeGuna4CQmEvK6t0VBqU=";
     })
   ];
 
