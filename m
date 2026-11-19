From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql84: 8.4.11 -> 8.4.13
Date: Thu, 19 Nov 2026 13:12:30 +0000
Message-ID: <590463.patch.aa490a20774e@nixpkgs.nixlore.dev>
In-Reply-To: <590463@nixpkgs.nixlore.dev>
References: <590463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590463/commits/aa490a20774ef9b9c36a9c97f465340edf65d48d
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql84/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
index 9403fcd2ace9..f26177991706 100644
--- a/pkgs/by-name/my/mysql84/package.nix
+++ b/pkgs/by-name/my/mysql84/package.nix
@@ -29,11 +29,11 @@
 let
   common = finalAttrs: {
 
-    version = "8.4.11";
+    version = "8.4.13";
 
     src = fetchurl {
       url = "https://dev.mysql.com/get/Downloads/MySQL-${lib.versions.majorMinor finalAttrs.version}/mysql-${finalAttrs.version}.tar.gz";
-      hash = "sha256-6zBRFk1iXdNGqCA/duDV1dmuxR2+nVF4jjnsaz8TlMI=";
+      hash = "sha256-9t3H9/tkYrq4tTOxPAavP/9X+pyhIlm4GrE82ZMLnVg=";
     };
 
     patches = [
