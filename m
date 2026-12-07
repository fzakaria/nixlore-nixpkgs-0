From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs-autobackup: add meta.mainProgram
Date: Mon, 07 Dec 2026 21:45:16 +0000
Message-ID: <598943.patch.c7ae4a605804@nixpkgs.nixlore.dev>
In-Reply-To: <598943@nixpkgs.nixlore.dev>
References: <598943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598943/commits/c7ae4a60580451ae6c7e9645ecf55252c0887fba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dac1b02071ab85ac9a44d30f122e7f80b2aae35b)
---
 pkgs/by-name/zf/zfs-autobackup/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zf/zfs-autobackup/package.nix b/pkgs/by-name/zf/zfs-autobackup/package.nix
index e73d9aa3cd83..2bb927170585 100644
--- a/pkgs/by-name/zf/zfs-autobackup/package.nix
+++ b/pkgs/by-name/zf/zfs-autobackup/package.nix
@@ -31,6 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/psy0rz/zfs_autobackup";
     changelog = "https://github.com/psy0rz/zfs_autobackup/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
+    mainProgram = "zfs-autobackup";
     maintainers = [ ];
   };
 })
