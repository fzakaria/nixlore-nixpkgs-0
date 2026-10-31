From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0.1
Date: Sat, 31 Oct 2026 00:20:15 +0000
Message-ID: <581199.patch.5a157947cd08@nixpkgs.nixlore.dev>
In-Reply-To: <581199@nixpkgs.nixlore.dev>
References: <581199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581199/commits/5a157947cd08f3e8d95e2bb3a71562ecbc86fcb1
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
