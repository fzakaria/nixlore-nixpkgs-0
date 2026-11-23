From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pint: 0.87.0 -> 0.90.0
Date: Mon, 23 Nov 2026 10:21:37 +0000
Message-ID: <592056.patch.0be10c0dc4ca@nixpkgs.nixlore.dev>
In-Reply-To: <592056@nixpkgs.nixlore.dev>
References: <592056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592056/commits/0be10c0dc4ca7fc7d8612cc0abf1e551ce83d3e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
index 1a0962ddbfbf..b6917c07211d 100644
--- a/pkgs/by-name/pi/pint/package.nix
+++ b/pkgs/by-name/pi/pint/package.nix
@@ -14,7 +14,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "pint";
-  version = "0.87.0";
+  version = "0.90.0";
 
   __structuredAttrs = true;
   # required for tests
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     owner = "cloudflare";
     repo = "pint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JPUEseo2J8JcsQ8BqYCh+jtw1p5gt5Av9z041M26rIs=";
+    hash = "sha256-MCB0H9j+m1x+stT2L1o28MkADYdyP+kXoXAdSPAv9EA=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-BjFX0RWvNQq6BCR24FpIWT2CTJkRK5mkg3kCEInGE2E=";
+  vendorHash = "sha256-gRx8DrbqNaO/KlNY2nq8Bmu6L2c42iOia7dy595Awe4=";
 
   ldflags = [
     "-s"
