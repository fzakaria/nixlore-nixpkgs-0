From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickup: 3.5.262 -> 3.5.402
Date: Tue, 06 Oct 2026 20:25:07 +0000
Message-ID: <571031.patch.e94f664ac434@nixpkgs.nixlore.dev>
In-Reply-To: <571031@nixpkgs.nixlore.dev>
References: <571031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571031/commits/e94f664ac434e5dea43eca3dc25534db77220f13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index d234cdba8843..ad62cd610d0f 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -11,12 +11,12 @@
 }:
 let
   pname = "clickup";
-  version = "3.5.262";
+  version = "3.5.402";
 
   src = fetchurl {
     # Using archive.org because the website doesn't store older versions of the software.
-    url = "https://web.archive.org/web/20260727110257/https://desktop.clickup.com/linux";
-    hash = "sha256-8stmEBpvU75JSMBZCjcObLndq+51bqTYb0PK1Yypudc=";
+    url = "https://web.archive.org/web/20261030061439/https://desktop.clickup.com/linux";
+    hash = "sha256-xJ4Ae0g7cmbgkyAtck0/Nl3LdCxTbJbnkIo0LEjmZ0I=";
   };
 
   appimage = appimageTools.wrapType2 {
