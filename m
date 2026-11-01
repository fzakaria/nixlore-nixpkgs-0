From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-vlsi: 8.3.685 -> 8.3.689
Date: Sun, 01 Nov 2026 03:06:04 +0000
Message-ID: <581630.patch.c80f1cebf658@nixpkgs.nixlore.dev>
In-Reply-To: <581630@nixpkgs.nixlore.dev>
References: <581630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581630/commits/c80f1cebf6581622733c7b52cf025c8af3afe8c0
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/ma/magic-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 138bca4e6218..b70d1d78bdc3 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "magic-vlsi";
-  version = "8.3.685";
+  version = "8.3.689";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = finalAttrs.version;
-    hash = "sha256-iDgeDfKdkHVwLmGe1fsHz1O7QbtoCVQRCjfLIF5qLGg=";
+    hash = "sha256-oY1em2QKD5ocycT54Fn3c3ywGmw47xCcecEFthsnpiI=";
     leaveDotGit = true;
   };
 
