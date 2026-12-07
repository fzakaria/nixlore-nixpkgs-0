From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs-autobackup: add meta.mainProgram
Date: Mon, 07 Dec 2026 00:19:37 +0000
Message-ID: <598519.patch.dac1b02071ab@nixpkgs.nixlore.dev>
In-Reply-To: <598519@nixpkgs.nixlore.dev>
References: <598519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598519/commits/dac1b02071ab85ac9a44d30f122e7f80b2aae35b
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
