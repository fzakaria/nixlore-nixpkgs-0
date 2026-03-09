From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce4-terminal: 1.1.5 -> 1.2.0
Date: Mon, 09 Mar 2026 13:21:00 +0000
Message-ID: <498224.patch.fda17897f0e2@nixpkgs.nixlore.dev>
In-Reply-To: <498224@nixpkgs.nixlore.dev>
References: <498224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498224/commits/fda17897f0e2791d25da1c6949f7c497829b411e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-terminal/-/compare/xfce4-terminal-1.1.5...xfce4-terminal-1.2.0
---
 pkgs/by-name/xf/xfce4-terminal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-terminal/package.nix b/pkgs/by-name/xf/xfce4-terminal/package.nix
index 6ae02810edcf..9315d0a7aeb3 100644
--- a/pkgs/by-name/xf/xfce4-terminal/package.nix
+++ b/pkgs/by-name/xf/xfce4-terminal/package.nix
@@ -24,14 +24,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-terminal";
-  version = "1.1.5";
+  version = "1.2.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-terminal";
     tag = "xfce4-terminal-${finalAttrs.version}";
-    hash = "sha256-qNXrxUjmuY6+k95/zcOu1/CUfhb1u0Ca91aFD3c4uoc=";
+    hash = "sha256-2zlx9pt9srMT6iKy89oKKdvh7YALOkyQTy7hRH60AOw=";
   };
 
   strictDeps = true;
