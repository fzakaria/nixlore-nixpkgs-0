From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mystmd: 1.12.0 -> 1.13.0
Date: Tue, 17 Nov 2026 11:21:06 +0000
Message-ID: <589466.patch.3e44973093d9@nixpkgs.nixlore.dev>
In-Reply-To: <589466@nixpkgs.nixlore.dev>
References: <589466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589466/commits/3e44973093d97b1bb7e45b6c7cc92b664b96f104
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mystmd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
index a0b91fd214ee..b30b2a826207 100644
--- a/pkgs/by-name/my/mystmd/package.nix
+++ b/pkgs/by-name/my/mystmd/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mystmd";
-  version = "1.12.0";
+  version = "1.13.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jupyter-book";
     repo = "mystmd";
     tag = "mystmd@${finalAttrs.version}";
-    hash = "sha256-iIBjXkObnZ8N6U2QF2jr/ctPxTud1gjxL3I1B6MDEWU=";
+    hash = "sha256-D2cGAv6AwsWsqjI1LbtPsEvzh56alEr772azCdDrXVA=";
   };
 
   node_modules = stdenv.mkDerivation {
