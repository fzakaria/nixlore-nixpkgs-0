From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocaml: Add georgyo to maintainers
Date: Tue, 13 Jan 2026 19:46:41 +0000
Message-ID: <479795.patch.cc3c8d8160d8@nixpkgs.nixlore.dev>
In-Reply-To: <479795@nixpkgs.nixlore.dev>
References: <479795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479795/commits/cc3c8d8160d87969aedd3db21353bbcfb3faaedc
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index 681acc6f6002..a9fc24a997dc 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -204,6 +204,8 @@ stdenv.mkDerivation (
       ];
       description = "OCaml is an industrial-strength programming language supporting functional, imperative and object-oriented styles";
 
+      maintainers = [ lib.maintainers.georgyo ];
+
       longDescription = ''
         OCaml is a general purpose programming language with an emphasis on expressiveness and safety. Developed for more than 20 years at Inria by a group of leading researchers, it has an advanced type system that helps catch your mistakes without getting in your way. It's used in environments where a single mistake can cost millions and speed matters, is supported by an active community, and has a rich set of libraries and development tools. It's widely used in teaching for its power and simplicity.
 
