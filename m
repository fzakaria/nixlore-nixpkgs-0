From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snipe-it: 8.8.4 -> 8.8.5
Date: Thu, 03 Dec 2026 08:17:49 +0000
Message-ID: <596973.patch.d7a4740d3273@nixpkgs.nixlore.dev>
In-Reply-To: <596973@nixpkgs.nixlore.dev>
References: <596973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596973/commits/d7a4740d3273e556e648b0a4de76d92f13360c06
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af2e49bb3e09aa8b1d8bb47483fc225fafb6179d)
---
 pkgs/by-name/sn/snipe-it/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
index 21b415f263d5..1661c1a8ccbe 100644
--- a/pkgs/by-name/sn/snipe-it/package.nix
+++ b/pkgs/by-name/sn/snipe-it/package.nix
@@ -12,16 +12,16 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "snipe-it";
-  version = "8.8.4";
+  version = "8.8.5";
 
   src = fetchFromGitHub {
     owner = "grokability";
     repo = "snipe-it";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XzPhCnEfcwb2wdRTsfWkPzMZQWuo23Xi5fjoUYiXEc4=";
+    hash = "sha256-bbGIl0Mc+LLjEyCeEyd2obkGG/sq+mQg6E5SMhk9ovw=";
   };
 
-  vendorHash = "sha256-Zk3+CvVtbsyMFgvvusiaG1k0rDd1G3w67nDzSlvyDyA=";
+  vendorHash = "sha256-POQC6fI73jF1QlG7+67ggRx5vcENWDHZzeoABmkc04o=";
 
   postInstall = ''
     snipe_it_out="$out/share/php/snipe-it"
