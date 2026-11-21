From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjuice: 1.7.4 -> 1.7.6
Date: Sat, 21 Nov 2026 01:02:03 +0000
Message-ID: <591108.patch.14d8d5b2bdae@nixpkgs.nixlore.dev>
In-Reply-To: <591108@nixpkgs.nixlore.dev>
References: <591108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591108/commits/14d8d5b2bdae030e3d9dfd199ce32eb282b0ea1b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjuice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libjuice/package.nix b/pkgs/by-name/li/libjuice/package.nix
index cabd538765f9..16963009ebad 100644
--- a/pkgs/by-name/li/libjuice/package.nix
+++ b/pkgs/by-name/li/libjuice/package.nix
@@ -7,14 +7,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjuice";
-  version = "1.7.4";
+  version = "1.7.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "paullouisageneau";
     repo = "libjuice";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zol24jt43fQP+CZPsBddvJx8PzXlWV4G42ikQQSBex4=";
+    hash = "sha256-LBSoNrmIs839RDAdIjYQqK3Nih8nu1MhRdbW4s6lD2M=";
   };
 
   strictDeps = true;
