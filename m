From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zpaqfranz: 64.4 -> 65.22
Date: Wed, 25 Nov 2026 03:43:55 +0000
Message-ID: <592804.patch.9e7002bdd73a@nixpkgs.nixlore.dev>
In-Reply-To: <592804@nixpkgs.nixlore.dev>
References: <592804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592804/commits/9e7002bdd73a20780494cb245e4ec1f47a513c92
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/zp/zpaqfranz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zp/zpaqfranz/package.nix b/pkgs/by-name/zp/zpaqfranz/package.nix
index 24e9527ba6fc..22ea5d08c04a 100644
--- a/pkgs/by-name/zp/zpaqfranz/package.nix
+++ b/pkgs/by-name/zp/zpaqfranz/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zpaqfranz";
-  version = "64.4";
+  version = "65.22";
 
   src = fetchFromGitHub {
     owner = "fcorbelli";
     repo = "zpaqfranz";
-    rev = finalAttrs.version;
-    hash = "sha256-RSMAFEZVjI8WNzR6ipG1ev4lVvJvda8/EtHh/IJsZ2M=";
+    tag = finalAttrs.version;
+    hash = "sha256-pzBmTxzAadazgPN3KihWYxpybc1Pl3JdGrVX7Iqrjb0=";
   };
 
   nativeBuildInputs = [
