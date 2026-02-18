From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsb-release: set pname and version
Date: Wed, 18 Feb 2026 09:41:09 +0000
Message-ID: <491703.patch.ab72ee6f366b@nixpkgs.nixlore.dev>
In-Reply-To: <491703@nixpkgs.nixlore.dev>
References: <491703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491703/commits/ab72ee6f366b0fdf56b2d8bf41569c64f8197432
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsb-release/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lsb-release/package.nix b/pkgs/by-name/ls/lsb-release/package.nix
index 2f2f80c941dc..46c6d2839022 100644
--- a/pkgs/by-name/ls/lsb-release/package.nix
+++ b/pkgs/by-name/ls/lsb-release/package.nix
@@ -7,7 +7,8 @@
 }:
 
 replaceVarsWith {
-  name = "lsb_release";
+  pname = "lsb_release";
+  version = lib.trivial.release;
 
   src = ./lsb_release.sh;
 
