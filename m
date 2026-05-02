From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] homebox: 0.26.2 -> 0.27.1
Date: Sat, 02 May 2026 12:15:08 +0000
Message-ID: <515858.patch.9e1b965c3aa4@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/9e1b965c3aa496b3536c942b0cadaba9b5b0b9ac
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sysadminsmedia/homebox/compare/v0.26.2...v0.27.1
---
 pkgs/by-name/ho/homebox/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ho/homebox/package.nix b/pkgs/by-name/ho/homebox/package.nix
index 3c895adea089..ae0071014543 100644
--- a/pkgs/by-name/ho/homebox/package.nix
+++ b/pkgs/by-name/ho/homebox/package.nix
@@ -13,18 +13,18 @@
 }:
 let
   pname = "homebox";
-  version = "0.26.2";
+  version = "0.27.1";
   src = fetchFromGitHub {
     owner = "sysadminsmedia";
     repo = "homebox";
     tag = "v${version}";
-    hash = "sha256-JUhRpUWbydy28Xw7j6oCKJLBmaOxcruWAdkqm+hvouY=";
+    hash = "sha256-dsZurmNjtJ8Dzpu/SPipI2/0ucZe/eQ5/sOdUovW6fo=";
   };
 in
 buildGoModule {
   inherit pname version src;
 
-  vendorHash = "sha256-peQaPSbxGn8MnbZPqCi5ptW+dMh9l4W1hB6HqBLTqh4=";
+  vendorHash = "sha256-1vpEn0KqzAn0aMdvb134zD2OwPSutB16aLm163nuCLw=";
   modRoot = "backend";
   # the goModules derivation inherits our buildInputs and buildPhases
   # Since we do pnpm thing in those it fails if we don't explicitly remove them
@@ -42,7 +42,7 @@ buildGoModule {
     src = "${src}/frontend";
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-oHS2uMWyuqpiK7yWznmZ2mgxPJpWsyOZL2wz6zBu0cc=";
+    hash = "sha256-irtyrx4gK2G6eZdscG+yghzgxnjbpAp0sGhkuaPt3/A=";
   };
   pnpmRoot = "../frontend";
 
