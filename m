From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfs-undelete: fix invalid unstable version scheme
Date: Sat, 29 Aug 2026 18:16:49 +0000
Message-ID: <557769.patch.7f0ec6030891@nixpkgs.nixlore.dev>
In-Reply-To: <557769@nixpkgs.nixlore.dev>
References: <557769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557769/commits/7f0ec6030891671f651c6cbb5ca3e409f6a31d0f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/xf/xfs-undelete/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xfs-undelete/package.nix b/pkgs/by-name/xf/xfs-undelete/package.nix
index 5d6595b43a96..d9a350c0aaa3 100644
--- a/pkgs/by-name/xf/xfs-undelete/package.nix
+++ b/pkgs/by-name/xf/xfs-undelete/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "xfs_undelete";
-  version = "unstable-2023-04-12";
+  version = "12.0-unstable-2023-04-11";
 
   src = fetchFromGitHub {
     repo = "xfs_undelete";
