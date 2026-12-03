From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldap-manager: 1.8.1 -> 1.9.0
Date: Thu, 03 Dec 2026 20:13:01 +0000
Message-ID: <597193.patch.340db7ee922d@nixpkgs.nixlore.dev>
In-Reply-To: <597193@nixpkgs.nixlore.dev>
References: <597193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597193/commits/340db7ee922d35102d8c8856134ddaf0b0b2c50e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldap-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ld/ldap-manager/package.nix b/pkgs/by-name/ld/ldap-manager/package.nix
index f3a9a6adf25a..75e77f178a78 100644
--- a/pkgs/by-name/ld/ldap-manager/package.nix
+++ b/pkgs/by-name/ld/ldap-manager/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ldap-manager";
-  version = "1.8.1";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "netresearch";
     repo = "ldap-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xkIu/NdpSGheCNfd5Ba09ODxXQ3NcKgLeqsCtl2vc9A=";
+    hash = "sha256-Z5/NcIYJKJE4d47u8gxJWYVbXD4stnpMXtIYReUc2MM=";
   };
 
-  vendorHash = "sha256-+RjnWUjGSItVgOhEKsDRZ7FsOKqsZw4NXaYFrE03yso=";
+  vendorHash = "sha256-oN/iLnvQylqRk7XixlWH7AVWqJq9PTCMhYwNG1mCU3g=";
 
   excludedPackages = [
     "internal/e2e"
