From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.rtl8821cu: 2025-05-08 -> 2025-10-09
Date: Fri, 14 Nov 2025 01:55:02 +0000
Message-ID: <461439.patch.c67b73ce65cc@nixpkgs.nixlore.dev>
In-Reply-To: <461439@nixpkgs.nixlore.dev>
References: <461439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461439/commits/c67b73ce65cc4f15c437c7f293a0318df301f9dd
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/morrownr/8821cu-20210916/compare/d74134a1c68f59f2b80cdd6c6afb8c1a8a687cbf..3d1fcf4bc838542ceb03b0b4e9e40600720cf6ae

- This update adds fixes for Linux kernel versions 6.15.y, 6.16.y and 6.17.y.
---
 pkgs/os-specific/linux/rtl8821cu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821cu/default.nix b/pkgs/os-specific/linux/rtl8821cu/default.nix
index 8e8bbf421bff..63c649cdbd50 100644
--- a/pkgs/os-specific/linux/rtl8821cu/default.nix
+++ b/pkgs/os-specific/linux/rtl8821cu/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "rtl8821cu";
-  version = "${kernel.version}-unstable-2025-05-08";
+  version = "${kernel.version}-unstable-2025-10-09";
 
   src = fetchFromGitHub {
     owner = "morrownr";
     repo = "8821cu-20210916";
-    rev = "d74134a1c68f59f2b80cdd6c6afb8c1a8a687cbf";
-    hash = "sha256-ExT7ONQeejFoMwUUXKua7wMnRi+3IYayLmlWIEWteK4=";
+    rev = "3d1fcf4bc838542ceb03b0b4e9e40600720cf6ae";
+    hash = "sha256-N22f4TOPyGIROcmkiUtPgOASVEbbSqsyOKMZTQpqjLs=";
   };
 
   hardeningDisable = [ "pic" ];
