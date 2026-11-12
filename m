From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fan2go: 0.15.0 -> 0.16.0
Date: Thu, 12 Nov 2026 02:59:16 +0000
Message-ID: <586998.patch.6f49a4601657@nixpkgs.nixlore.dev>
In-Reply-To: <586998@nixpkgs.nixlore.dev>
References: <586998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586998/commits/6f49a46016576ac848937d3cd3d30302466db765
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fan2go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fan2go/package.nix b/pkgs/by-name/fa/fan2go/package.nix
index 6a6f5ad2ba1d..a937cc63baa6 100644
--- a/pkgs/by-name/fa/fan2go/package.nix
+++ b/pkgs/by-name/fa/fan2go/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "fan2go";
-  version = "0.15.0";
+  version = "0.16.0";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "markusressel";
     repo = "fan2go";
     tag = finalAttrs.version;
-    hash = "sha256-LEPyyVlVPbGnAfRF0E7wr4fQqRNSKKSsDSKGBCISt5A=";
+    hash = "sha256-i7igIENEv7sYVO4vxe1S83hkmPFCvM7yCJInnvRyrIk=";
     leaveDotGit = true;
     postFetch = ''
       cd $out
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-LydoBk7qt3Xsf13isJ/yTf6a+FExV9TSSUfD5Tu8Hqk=";
+  vendorHash = "sha256-6VutHHXmK5nEZ1tLVIb7Ff7wwjCtTi4OKoTy8rvGiL4=";
 
   nativeBuildInputs = lib.optionals enableNVML [
     autoAddDriverRunpath
