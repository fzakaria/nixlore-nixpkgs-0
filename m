From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] linux/common-config: update NTFS_FS
Date: Mon, 02 Nov 2026 13:12:31 +0000
Message-ID: <582228.patch.51720f5eb2f1@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/51720f5eb2f1a22e5dd740a38af47197ffea897c
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed in 6.1

https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/commit/?id=b06b4fc2138ded8ee0b3dc602991ff6dbb10dd0a

Not-cherry-picked-because: removed on unstable
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 33f562d066e9..a65e5839af5a 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -710,7 +710,7 @@ let
       EXT4_FS_POSIX_ACL = yes;
       EXT4_FS_SECURITY = yes;
 
-      NTFS_FS = whenBetween "5.15" "6.5" no;
+      NTFS_FS = whenBetween "5.15" "6.0" no;
       NTFS_FS_POSIX_ACL = whenAtLeast "7.1" yes;
       NTFS_FS_WOF_COMPRESSION = whenAtLeast "7.3" yes;
       NTFS3_LZX_XPRESS = whenAtLeast "5.15" yes;
