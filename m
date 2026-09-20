From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfd: 1.1.5 -> 1.1.6
Date: Sun, 20 Sep 2026 22:26:40 +0000
Message-ID: <565360.patch.d2c7d3d37217@nixpkgs.nixlore.dev>
In-Reply-To: <565360@nixpkgs.nixlore.dev>
References: <565360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565360/commits/d2c7d3d372176cc833c3f752da55d0baa6697142
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfd/package.nix b/pkgs/by-name/xf/xfd/package.nix
index 4bc11cb2b2cb..f60a69c43f75 100644
--- a/pkgs/by-name/xf/xfd/package.nix
+++ b/pkgs/by-name/xf/xfd/package.nix
@@ -18,7 +18,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfd";
-  version = "1.1.5";
+  version = "1.1.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "xfd";
     tag = "xfd-${finalAttrs.version}";
-    hash = "sha256-mdDnS6315po8/DafpGJDzGJTPV0HsRbSLlqSaN11d6o=";
+    hash = "sha256-xX2rPHEEDsvHhbpcU74POvi+JC4TA1WbVKiebncWXUI=";
   };
 
   strictDeps = true;
