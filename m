From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mlton: add poz as maintainer
Date: Sun, 16 Nov 2025 00:29:35 +0000
Message-ID: <462095.patch.af2296d9d43f@nixpkgs.nixlore.dev>
In-Reply-To: <462095@nixpkgs.nixlore.dev>
References: <462095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462095/commits/af2296d9d43f4ba7cfe21a13baeba54268b9d08c
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mlton/meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/mlton/meta.nix b/pkgs/development/compilers/mlton/meta.nix
index e65714f12a9b..acfc311ead7a 100644
--- a/pkgs/development/compilers/mlton/meta.nix
+++ b/pkgs/development/compilers/mlton/meta.nix
@@ -14,6 +14,7 @@
 
   homepage = "http://mlton.org/";
   license = lib.licenses.smlnj;
+  maintainers = [ lib.maintainers.poz ];
   platforms = [
     "i686-linux"
     "x86_64-linux"
