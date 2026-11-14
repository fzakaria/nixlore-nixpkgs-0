From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsprogs: 7.2.1 -> 7.3.0
Date: Sat, 14 Nov 2026 07:01:22 +0000
Message-ID: <587991.patch.7991701095af@nixpkgs.nixlore.dev>
In-Reply-To: <587991@nixpkgs.nixlore.dev>
References: <587991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587991/commits/7991701095af7d816aa5e988c16c06867b04e5f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfsprogs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfsprogs/package.nix b/pkgs/by-name/xf/xfsprogs/package.nix
index 465e00c3f161..a439ac7e67f2 100644
--- a/pkgs/by-name/xf/xfsprogs/package.nix
+++ b/pkgs/by-name/xf/xfsprogs/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfsprogs";
-  version = "7.2.1";
+  version = "7.3.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/fs/xfs/xfsprogs/xfsprogs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-xF9f2B/evNrmGTj8/f+GyZYLOfyJoG32M3MNk4ds0n0=";
+    hash = "sha256-MQwR6eHTNgZJIcwSPeXISjMdWr48O4KurbiaGR00tEk=";
   };
 
   postPatch = ''
