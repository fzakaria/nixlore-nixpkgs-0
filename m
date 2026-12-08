From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] z3: enable structuredAttrs
Date: Tue, 08 Dec 2026 11:38:17 +0000
Message-ID: <599203.patch.8757cbac83c9@nixpkgs.nixlore.dev>
In-Reply-To: <599203@nixpkgs.nixlore.dev>
References: <599203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599203/commits/8757cbac83c9fde9ac5d6ad3b32a79a69dfd5742
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z3/z3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/z3/z3/package.nix b/pkgs/by-name/z3/z3/package.nix
index 69023f42bf72..3449d0db24e1 100644
--- a/pkgs/by-name/z3/z3/package.nix
+++ b/pkgs/by-name/z3/z3/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     python3Packages.python
