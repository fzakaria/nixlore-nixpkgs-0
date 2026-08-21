From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce4-dict: 0.8.9 -> 0.8.10
Date: Fri, 21 Aug 2026 15:53:11 +0000
Message-ID: <555113.patch.f444dfc5dbee@nixpkgs.nixlore.dev>
In-Reply-To: <555113@nixpkgs.nixlore.dev>
References: <555113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555113/commits/f444dfc5dbee1e1e4ab78dec95683c1b190caa93
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-dict/-/compare/xfce4-dict-0.8.9...xfce4-dict-0.8.10
---
 pkgs/by-name/xf/xfce4-dict/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-dict/package.nix b/pkgs/by-name/xf/xfce4-dict/package.nix
index e5adef9a0bb3..d4d7f028f841 100644
--- a/pkgs/by-name/xf/xfce4-dict/package.nix
+++ b/pkgs/by-name/xf/xfce4-dict/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-dict";
-  version = "0.8.9";
+  version = "0.8.10";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-dict";
     tag = "xfce4-dict-${finalAttrs.version}";
-    hash = "sha256-cl5TnPlgGUZ4esdkptyXO+LagdAboSzR4m0cCre9RHA=";
+    hash = "sha256-d/D6qcW3k2YsLJo5kohTOHLShHjofmHcR1Qfwe3ZFIk=";
   };
 
   strictDeps = true;
