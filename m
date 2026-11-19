From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vice-x128: 0-unstable-2026-10-30 -> 0-unstable-2026-11-09
Date: Thu, 19 Nov 2026 18:44:35 +0000
Message-ID: <590555.patch.08572dc20e47@nixpkgs.nixlore.dev>
In-Reply-To: <590555@nixpkgs.nixlore.dev>
References: <590555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590555/commits/08572dc20e472d19aa8230f957f2cfae7eea0e62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vice.nix b/pkgs/by-name/li/libretroPackages/cores/vice.nix
index 493954c2a880..e1a6b9e9c2b5 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vice.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vice.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "vice-${type}";
-  version = "0-unstable-2026-10-30";
+  version = "0-unstable-2026-11-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vice-libretro";
-    rev = "5ebe7d333ab15be57a9dde5f46c29a5bbd5f44f8";
-    hash = "sha256-faDEBBp24kHphjHWh6enXxVfagBtAOx9eJc1xU++lIc=";
+    rev = "76cde0b2cc4e52106618f2cc5d9d1112d9205c89";
+    hash = "sha256-taVseLw61F/qmSj7Mpoll/h9mxf5mAcW8nCSsy47dBg=";
   };
 
   makefile = "Makefile";
