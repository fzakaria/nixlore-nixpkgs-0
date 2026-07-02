From: "Marek Kubica" <marek@tarides.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml: Update license
Date: Thu, 02 Jul 2026 13:12:09 +0000
Message-ID: <537796.patch.5bae6f228772@nixpkgs.nixlore.dev>
In-Reply-To: <537796@nixpkgs.nixlore.dev>
References: <537796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537796/commits/5bae6f2287726944fa167d79bb2c681d43a99aeb
X-GitHub-Login: Leonidas-from-XIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml has switched away from QPL to LGPL2.1 around 10 years ago:
https://github.com/ocaml/ocaml/commit/7fc2d214c4ee8853615fc3e5649f45e11d85378d
at the 4.04 release.

Nixpkgs does not have such old versions so might as well set the version
for all of them to `lgpl21`.
---
 pkgs/development/compilers/ocaml/generic.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index d074173a8143..38fbc755582a 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -214,10 +214,7 @@ stdenv.mkDerivation (
     meta = {
       homepage = "https://ocaml.org/";
       branch = versionNoPatch;
-      license = with lib.licenses; [
-        qpl # compiler
-        lgpl2 # library
-      ];
+      license = lib.licenses.lgpl21;
       description = "OCaml is an industrial-strength programming language supporting functional, imperative and object-oriented styles";
 
       maintainers = [ lib.maintainers.georgyo ];
