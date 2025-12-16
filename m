From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] imapsync: 2.290 -> 2.314
Date: Tue, 16 Dec 2025 06:47:24 +0000
Message-ID: <471264.patch.a1ca4295d228@nixpkgs.nixlore.dev>
In-Reply-To: <471264@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264/commits/a1ca4295d228d4d3fcd1095c2d021030ca4468c7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapsync/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/imapsync/package.nix b/pkgs/by-name/im/imapsync/package.nix
index 580650d4856f..6c0a5c452f3d 100644
--- a/pkgs/by-name/im/imapsync/package.nix
+++ b/pkgs/by-name/im/imapsync/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imapsync";
-  version = "2.290";
+  version = "2.314";
 
   src = fetchurl {
     url = "https://imapsync.lamiral.info/dist/old_releases/${finalAttrs.version}/imapsync-${finalAttrs.version}.tgz";
-    hash = "sha256-uFhTxnaUDP793isfpF/7T8d4AnXDL4uN6zU8igY+EFE=";
+    hash = "sha256-NOFxXGWEiJ/zvZwKzC+rJURGKCvtqQyOWnGoOzpZ28o=";
   };
 
   postPatch = ''
@@ -33,9 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     CryptOpenSSLRSA
     DataUniqid
     DistCheckConflicts
+    EmailAddress
     EncodeIMAPUTF7
     FileCopyRecursive
     FileTail
+    HTTPDaemon
+    HTTPDaemonSSL
     IOSocketINET6
     IOTee
     JSONWebToken
@@ -43,8 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     MailIMAPClient
     ModuleImplementation
     ModuleScanDeps
-    NetServer
     NTLM
+    NetDNS
+    NetServer
     PackageStash
     PackageStashXS
     ProcProcessTable
