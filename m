From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0.1
Date: Wed, 11 Nov 2026 15:52:54 +0000
Message-ID: <586785.patch.865827d57a11@nixpkgs.nixlore.dev>
In-Reply-To: <586785@nixpkgs.nixlore.dev>
References: <586785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586785/commits/865827d57a115e904c6cb0e827787fa370cd876e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmlinux-to-elf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
index 3fef7b3aa060..e857e5bddd40 100644
--- a/pkgs/by-name/vm/vmlinux-to-elf/package.nix
+++ b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
@@ -5,7 +5,7 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "vmlinux-to-elf";
-  version = "0-unstable-2024-07-20";
+  version = "1.4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
