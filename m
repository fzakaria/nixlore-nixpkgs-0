From: "Kate" <kit-ty-kate@exn.st>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opam: 2.5.0 -> 2.5.1
Date: Wed, 15 Apr 2026 22:58:21 +0000
Message-ID: <510436.patch.9bba9915ce3c@nixpkgs.nixlore.dev>
In-Reply-To: <510436@nixpkgs.nixlore.dev>
References: <510436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510436/commits/9bba9915ce3c292c5565353b283062ba8e2d81b6
X-GitHub-Login: kit-ty-kate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
index 1ac4ffa3db94..1f568b7f4e5e 100644
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ b/pkgs/development/tools/ocaml/opam/default.nix
@@ -15,11 +15,11 @@ assert lib.versionAtLeast ocaml.version "4.08.0";
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opam";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchurl {
     url = "https://github.com/ocaml/opam/releases/download/${finalAttrs.version}/opam-full-${finalAttrs.version}.tar.gz";
-    hash = "sha256-JfuY+WLEInwSYeFCr8aKQWd45ugZYAvV7j7EoYrh4jg=";
+    hash = "sha256-SMW/r19cQEjMX0ACXec4X1utOoJpdWIWzW3S8hUAM+0=";
   };
 
   strictDeps = true;
