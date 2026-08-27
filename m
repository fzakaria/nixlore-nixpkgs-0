From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghorg: 1.11.14 -> 1.11.15
Date: Thu, 27 Aug 2026 00:37:37 +0000
Message-ID: <556869.patch.a0ae7887bacb@nixpkgs.nixlore.dev>
In-Reply-To: <556869@nixpkgs.nixlore.dev>
References: <556869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556869/commits/a0ae7887bacbdebc96f8279a05c0a3c442243695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghorg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghorg/package.nix b/pkgs/by-name/gh/ghorg/package.nix
index 4e2614302f5a..13bf69b4174d 100644
--- a/pkgs/by-name/gh/ghorg/package.nix
+++ b/pkgs/by-name/gh/ghorg/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "ghorg";
-  version = "1.11.14";
+  version = "1.11.15";
 
   src = fetchFromGitHub {
     owner = "gabrie30";
     repo = "ghorg";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-YLnUF/tnE/WJ9beFNaLrVnrjZN7L/hzsLilEqHl1+L4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Kf7ROPogVBRNujd63UEQCV9wBglGMO3gZdMaYam4hX4=";
   };
 
   doCheck = false;
