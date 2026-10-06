From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odoo18: unpin python version
Date: Tue, 06 Oct 2026 14:21:58 +0000
Message-ID: <570902.patch.4b14d43f3054@nixpkgs.nixlore.dev>
In-Reply-To: <570902@nixpkgs.nixlore.dev>
References: <570902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570902/commits/4b14d43f305492de867fc31674fdcd177bd09bed
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odoo18/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odoo18/package.nix b/pkgs/by-name/od/odoo18/package.nix
index 985f7bb1bc26..50c8e4b14834 100644
--- a/pkgs/by-name/od/odoo18/package.nix
+++ b/pkgs/by-name/od/odoo18/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchzip,
-  python312,
+  python3,
   rtlcss,
   wkhtmltopdf,
   nixosTests,
@@ -10,7 +10,7 @@
 let
   odoo_version = "18.0";
   odoo_release = "20260420";
-  python = python312.override {
+  python = python3.override {
     self = python;
   };
 in
