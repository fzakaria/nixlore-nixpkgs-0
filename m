From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] l2md: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:46:18 +0000
Message-ID: <565848.patch.c02265c2d539@nixpkgs.nixlore.dev>
In-Reply-To: <565848@nixpkgs.nixlore.dev>
References: <565848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565848/commits/c02265c2d539ea90d9aa7b389b5fc5b9ff48eedc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/l2/l2md/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/l2/l2md/package.nix b/pkgs/by-name/l2/l2md/package.nix
index 4a1d04f08cfb..12b703b9a7ea 100644
--- a/pkgs/by-name/l2/l2md/package.nix
+++ b/pkgs/by-name/l2/l2md/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "l2md";
-  version = "unstable-2021-10-27";
+  version = "0-unstable-2021-10-27";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/dborkman/l2md.git/snapshot/l2md-9db252bc1716ebaf0abd3a47a59ea78e4e6253d6.tar.gz";
