From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] y509: 1.15.0 -> 1.17.0
Date: Mon, 30 Nov 2026 00:32:55 +0000
Message-ID: <595317.patch.74cb5b5a316d@nixpkgs.nixlore.dev>
In-Reply-To: <595317@nixpkgs.nixlore.dev>
References: <595317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595317/commits/74cb5b5a316dcd36b7f10fb3673a6bfed7dc0255
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/y5/y509/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/y5/y509/package.nix b/pkgs/by-name/y5/y509/package.nix
index 6e9cc4dc2cc4..1ddf96f4a750 100644
--- a/pkgs/by-name/y5/y509/package.nix
+++ b/pkgs/by-name/y5/y509/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "y509";
-  version = "1.15.0";
+  version = "1.17.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGo127Module (finalAttrs: {
     owner = "kanywst";
     repo = "y509";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7fpFf3zzTScVbypAYAaVeIwuTRtnlNLyYRVzBAoQhu8=";
+    hash = "sha256-41Zx+9ARFDyZgC1sMC8sgmQDon+mGmjxq5+NcOe7jR0=";
   };
 
-  vendorHash = "sha256-3zjHwlh5ZiyU0UCEYZ42TBQ9MTvBoYd2LJhGANmPXbo=";
+  vendorHash = "sha256-5Jum1LbguYpNUnTMEPBnCFLBMgmxToQXfRvUFIw554Q=";
 
   subPackages = [ "cmd/y509" ];
 
