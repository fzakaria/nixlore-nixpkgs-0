From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitrise: 2.45.0 -> 3.0.0
Date: Thu, 24 Sep 2026 11:42:04 +0000
Message-ID: <566487.patch.5fb25c66e37a@nixpkgs.nixlore.dev>
In-Reply-To: <566487@nixpkgs.nixlore.dev>
References: <566487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566487/commits/5fb25c66e37ace50defb8fd7668735a259c8c9f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitrise/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
index 96a998e8d0fa..af93eab9127d 100644
--- a/pkgs/by-name/bi/bitrise/package.nix
+++ b/pkgs/by-name/bi/bitrise/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "bitrise";
-  version = "2.45.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "bitrise-io";
     repo = "bitrise";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WqW0ryP29kmKtSk88bbZ2E+VwesJbqXwB3k+PM6iLb8=";
+    hash = "sha256-ANORdYNZ/7aV4ZRIO/2iNo9DoSyRqJEJmD6iEwxMbmw=";
   };
 
   # many tests rely on writable $HOME/.bitrise and require network access
