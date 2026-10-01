From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjuice: 1.7.3 -> 1.7.4
Date: Thu, 01 Oct 2026 00:24:30 +0000
Message-ID: <568824.patch.7e8bac10fdcd@nixpkgs.nixlore.dev>
In-Reply-To: <568824@nixpkgs.nixlore.dev>
References: <568824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568824/commits/7e8bac10fdcdcb39d0ce8f34fab65dadadd59cf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjuice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libjuice/package.nix b/pkgs/by-name/li/libjuice/package.nix
index 4d38f61072df..cabd538765f9 100644
--- a/pkgs/by-name/li/libjuice/package.nix
+++ b/pkgs/by-name/li/libjuice/package.nix
@@ -7,14 +7,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjuice";
-  version = "1.7.3";
+  version = "1.7.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "paullouisageneau";
     repo = "libjuice";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XUcutgrP96hdXGUl4JjN2iovdkwYRw9LP6ze6S4Wp+A=";
+    hash = "sha256-Zol24jt43fQP+CZPsBddvJx8PzXlWV4G42ikQQSBex4=";
   };
 
   strictDeps = true;
