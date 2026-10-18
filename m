From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.3.6.1
Date: Sun, 18 Oct 2026 10:50:57 +0000
Message-ID: <575561.patch.de05c81863e0@nixpkgs.nixlore.dev>
In-Reply-To: <575561@nixpkgs.nixlore.dev>
References: <575561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575561/commits/de05c81863e0bf0e9b61a649fcf420bf59bb0bc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmlinux-to-elf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vm/vmlinux-to-elf/package.nix b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
index 3fef7b3aa060..129e77ceb506 100644
--- a/pkgs/by-name/vm/vmlinux-to-elf/package.nix
+++ b/pkgs/by-name/vm/vmlinux-to-elf/package.nix
@@ -5,7 +5,7 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "vmlinux-to-elf";
-  version = "0-unstable-2024-07-20";
+  version = "1.3.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
