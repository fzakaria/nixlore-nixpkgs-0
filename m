From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linux/common-config: update NTFS_FS
Date: Wed, 21 Oct 2026 10:54:42 +0000
Message-ID: <576783.patch.6092e961e26e@nixpkgs.nixlore.dev>
In-Reply-To: <576783@nixpkgs.nixlore.dev>
References: <576783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576783/commits/6092e961e26e1cfb5c4ab8e5933f0398406e7299
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed in 6.6

https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=6626fb859f4c4772f2f59751d23937716e03f98f
(cherry picked from commit 13deebc976cc25ad73afcd48357f87c7b80c1a2b)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 94d9f55743a1..33f562d066e9 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -710,7 +710,7 @@ let
       EXT4_FS_POSIX_ACL = yes;
       EXT4_FS_SECURITY = yes;
 
-      NTFS_FS = whenBetween "5.15" "6.9" no;
+      NTFS_FS = whenBetween "5.15" "6.5" no;
       NTFS_FS_POSIX_ACL = whenAtLeast "7.1" yes;
       NTFS_FS_WOF_COMPRESSION = whenAtLeast "7.3" yes;
       NTFS3_LZX_XPRESS = whenAtLeast "5.15" yes;
