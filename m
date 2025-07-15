From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linuxPackages.broadcom_sta: add nullcube as maintainer
Date: Tue, 15 Jul 2025 00:19:23 +0000
Message-ID: <425249.patch.3cb01910b060@nixpkgs.nixlore.dev>
In-Reply-To: <425249@nixpkgs.nixlore.dev>
References: <425249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425249/commits/3cb01910b060c022645487122051597f18724a7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51b4ad9e00ee5536c55110abca0f62ee2b7085e4)
---
 pkgs/os-specific/linux/broadcom-sta/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
index 1fee859946b2..3c318630d005 100644
--- a/pkgs/os-specific/linux/broadcom-sta/default.nix
+++ b/pkgs/os-specific/linux/broadcom-sta/default.nix
@@ -96,7 +96,10 @@ stdenv.mkDerivation {
     description = "Kernel module driver for some Broadcom's wireless cards";
     homepage = "http://www.broadcom.com/support/802.11/linux_sta.php";
     license = lib.licenses.unfreeRedistributable;
-    maintainers = [ lib.maintainers.j0hax ];
+    maintainers = with lib.maintainers; [
+      j0hax
+      nullcube
+    ];
     platforms = lib.platforms.linux;
   };
 }
