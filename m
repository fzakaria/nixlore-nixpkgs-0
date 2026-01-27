From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.3.6
Date: Tue, 27 Jan 2026 19:05:56 +0000
Message-ID: <484474.patch.777dc1a12f70@nixpkgs.nixlore.dev>
In-Reply-To: <484474@nixpkgs.nixlore.dev>
References: <484474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484474/commits/777dc1a12f70836348890a7c9032688e5c4f21b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmlinux-to-elf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
index 3fef7b3aa060..1eeb2dd1f93d 100644
--- a/pkgs/by-name/vm/vmlinux-to-elf/package.nix
+++ b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
@@ -5,7 +5,7 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "vmlinux-to-elf";
-  version = "0-unstable-2024-07-20";
+  version = "1.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
