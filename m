From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lndir: enable structuredAttrs
Date: Mon, 31 Aug 2026 09:44:08 +0000
Message-ID: <558321.patch.4a5dc3be091d@nixpkgs.nixlore.dev>
In-Reply-To: <558321@nixpkgs.nixlore.dev>
References: <558321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558321/commits/4a5dc3be091d2bec9d690b5ffcea95fbdf6136de
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lndir/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ln/lndir/package.nix b/pkgs/by-name/ln/lndir/package.nix
index 9e18819a4947..0e052be89858 100644
--- a/pkgs/by-name/ln/lndir/package.nix
+++ b/pkgs/by-name/ln/lndir/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Create a shadow directory of symbolic links to another directory tree";
     homepage = "https://gitlab.freedesktop.org/xorg/util/lndir";
