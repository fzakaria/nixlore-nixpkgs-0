From: "Lonny Wong" <lonnywong@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trzsz-ssh: 0.1.28 -> 0.1.29
Date: Sun, 06 Dec 2026 11:33:02 +0000
Message-ID: <598287.patch.465e8d6b95c1@nixpkgs.nixlore.dev>
In-Reply-To: <598287@nixpkgs.nixlore.dev>
References: <598287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598287/commits/465e8d6b95c19750684c9776ab972e171c091e11
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trzsz-ssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
index 7468e2cf31a0..a6e492869dfe 100644
--- a/pkgs/by-name/tr/trzsz-ssh/package.nix
+++ b/pkgs/by-name/tr/trzsz-ssh/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trzsz-ssh";
-  version = "0.1.28";
+  version = "0.1.29";
 
   src = fetchFromGitHub {
     owner = "trzsz";
     repo = "trzsz-ssh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P4xVb0LTluIPwDckl+IZpEQkra/2Jy7GheX6vlSuFTs=";
+    hash = "sha256-/C3YAb9ui824ICWpNyEotcK0T79EBdtwF7+nheyAO/E=";
   };
 
-  vendorHash = "sha256-UFM3mkRLni0lDM/XGap8aOIIV1V8fYVVyQ4Au8zFPPs=";
+  vendorHash = "sha256-6Lklyt3A9KEMgxcCgpZEplO0XxrtEFvCzye71EfIeGc=";
 
   ldflags = [
     "-s"
