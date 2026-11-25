From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] sshuttle: 1.3.2 -> 2.0.0
Date: Wed, 25 Nov 2026 10:08:39 +0000
Message-ID: <592968.patch.6c8bb1adae53@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/6c8bb1adae53166f5189d4cc868f89ea74f06591
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 523ad2056ca7bf93bbfcb927ae73bb3428667211)
---
 pkgs/by-name/ss/sshuttle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/sshuttle/package.nix b/pkgs/by-name/ss/sshuttle/package.nix
index e30011d6803f..15fff98be47b 100644
--- a/pkgs/by-name/ss/sshuttle/package.nix
+++ b/pkgs/by-name/ss/sshuttle/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sshuttle";
-  version = "1.3.2";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sshuttle";
     repo = "sshuttle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rvhh99DO/4J1p0JZJauOnvQZKtZBvxu+7hNnNgsXn2w=";
+    hash = "sha256-0hrk1te20OcCvAFRkkBPTpv2A5w9EpF5ETIcheofG8o=";
   };
 
   build-system = [ python3Packages.hatchling ];
@@ -70,7 +70,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       Works with Linux and Mac OS and supports DNS tunneling.
     '';
     homepage = "https://github.com/sshuttle/sshuttle";
-    changelog = "https://github.com/sshuttle/sshuttle/blob/${finalAttrs.src.tag}/CHANGES.rst";
+    changelog = "https://github.com/sshuttle/sshuttle/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
       carlosdagos
