From: "Kate" <kit-ty-kate@exn.st>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opam: 2.4.0 -> 2.4.1
Date: Fri, 18 Jul 2025 13:05:13 +0000
Message-ID: <426371.patch.0e6b1835524c@nixpkgs.nixlore.dev>
In-Reply-To: <426371@nixpkgs.nixlore.dev>
References: <426371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426371/commits/0e6b1835524c849bccd82b801f8e706f5b29fa05
X-GitHub-Login: kit-ty-kate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
index 42a8efc3ded1..4198995392f7 100644
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ b/pkgs/development/tools/ocaml/opam/default.nix
@@ -15,11 +15,11 @@ assert lib.versionAtLeast ocaml.version "4.08.0";
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opam";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchurl {
     url = "https://github.com/ocaml/opam/releases/download/${finalAttrs.version}/opam-full-${finalAttrs.version}.tar.gz";
-    hash = "sha256-EZ9B77EZLa019Ef78cYgL/wzEQXpSdKYCnXfjLLJMoI=";
+    hash = "sha256-xNBTApeTxxTk5zQLEVdCjA+QeDWF+xfzUVgkemQEZ9k=";
   };
 
   strictDeps = true;
