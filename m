From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nfs-ganesha: 15.10 -> 15.13
Date: Tue, 24 Nov 2026 20:48:54 +0000
Message-ID: <592700.patch.02940d137920@nixpkgs.nixlore.dev>
In-Reply-To: <592700@nixpkgs.nixlore.dev>
References: <592700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592700/commits/02940d137920336d394c3ab530174312bc96143c
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index 3e2784631a2b..316e2366cdbf 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nfs-ganesha";
-  version = "15.10"; # nixpkgs-update: no auto update
+  version = "15.13"; # nixpkgs-update: no auto update
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nfs-ganesha";
     repo = "nfs-ganesha";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-tJ0wbLdDQrTd07StcPiTPOhwPCLWOSZdouF4MhOQqsw=";
+    hash = "sha256-aQHOfbvCEycHBoPh7gcJ4pTX70DRhRR1PiG/RB97+7s=";
     fetchSubmodules = true;
   };
 
