From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scion: 0.12.0 -> 0.13.0
Date: Sun, 09 Nov 2025 10:10:29 +0000
Message-ID: <460012.patch.c2f1ba87fb09@nixpkgs.nixlore.dev>
In-Reply-To: <460012@nixpkgs.nixlore.dev>
References: <460012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460012/commits/c2f1ba87fb0951c99e397caa8bfc999d3fb94e0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
index cad28b77aa4f..36e59f5725b3 100644
--- a/pkgs/by-name/sc/scion/package.nix
+++ b/pkgs/by-name/sc/scion/package.nix
@@ -8,16 +8,16 @@
 buildGoModule (finalAttrs: {
   pname = "scion";
 
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "scionproto";
     repo = "scion";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J51GIQQhS623wFUU5dI/TwT2rkDH69518lpdCLZ/iM0=";
+    hash = "sha256-JKQn7iudVgOS2bwuJOFTYzC2SS30uOqduIhLbr1fchU=";
   };
 
-  vendorHash = "sha256-Ew/hQM8uhaM89sCcPKUBbiGukDq3h5x+KID3w/8BDHg=";
+  vendorHash = "sha256-W+3oaP50w2zO9kv1o0hEOdg1wNOsI+p8EaDyfYHab+Q=";
 
   excludedPackages = [
     "acceptance"
