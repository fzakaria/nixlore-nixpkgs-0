From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xapp-symbolic-icons: 1.1.1 -> 1.1.2
Date: Tue, 10 Nov 2026 22:08:42 +0000
Message-ID: <586434.patch.f133d23efad3@nixpkgs.nixlore.dev>
In-Reply-To: <586434@nixpkgs.nixlore.dev>
References: <586434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586434/commits/f133d23efad36c3aeed4f20b89c820468e57e3db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xapp-symbolic-icons/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xapp-symbolic-icons/package.nix b/pkgs/by-name/xa/xapp-symbolic-icons/package.nix
index 65104d087b65..1616e02b8cfd 100644
--- a/pkgs/by-name/xa/xapp-symbolic-icons/package.nix
+++ b/pkgs/by-name/xa/xapp-symbolic-icons/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xapp-symbolic-icons";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "xapp-symbolic-icons";
     tag = finalAttrs.version;
-    hash = "sha256-5PDaxk3NXbtzmbXXU4fqq31M3DZuv3NPJ+Es71YQVoI=";
+    hash = "sha256-h6POzWQekVObjGuGAFSFA1zjgkYbkBkRw1m87nthicU=";
   };
 
   nativeBuildInputs = [
