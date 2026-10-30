From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/44] linux/common-config: remove NTFS_FS
Date: Fri, 30 Oct 2026 12:59:46 +0000
Message-ID: <580971.patch.22ade419b85a@nixpkgs.nixlore.dev>
In-Reply-To: <580971@nixpkgs.nixlore.dev>
References: <580971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580971/commits/22ade419b85a21aa83c13684accb01435ae2970e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed in 6.1

https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=b06b4fc2138ded8ee0b3dc602991ff6dbb10dd0a
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index a80045a5179d..97308e82e99d 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -696,7 +696,6 @@ let
       EXT4_FS_POSIX_ACL = yes;
       EXT4_FS_SECURITY = yes;
 
-      NTFS_FS = whenOlder "6.5" no;
       NTFS_FS_POSIX_ACL = whenAtLeast "7.1" yes;
       NTFS_FS_WOF_COMPRESSION = whenAtLeast "7.3" yes;
       NTFS3_LZX_XPRESS = yes;
