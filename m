From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs-autobackup: fix typo in meta.description
Date: Mon, 07 Dec 2026 00:19:36 +0000
Message-ID: <598519.patch.d6a804948631@nixpkgs.nixlore.dev>
In-Reply-To: <598519@nixpkgs.nixlore.dev>
References: <598519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598519/commits/d6a8049486318300ffa39e888e36b056b0594216
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zf/zfs-autobackup/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zf/zfs-autobackup/package.nix b/pkgs/by-name/zf/zfs-autobackup/package.nix
index 9edf3ba1de68..e73d9aa3cd83 100644
--- a/pkgs/by-name/zf/zfs-autobackup/package.nix
+++ b/pkgs/by-name/zf/zfs-autobackup/package.nix
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "zfs_autobackup" ];
 
   meta = {
-    description = "ZFS backup, replicationand snapshot tool";
+    description = "ZFS backup, replication and snapshot tool";
     homepage = "https://github.com/psy0rz/zfs_autobackup";
     changelog = "https://github.com/psy0rz/zfs_autobackup/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
