From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocaml:_5.4.0_=E2=86=92_5.4.1?=
Date: Thu, 19 Feb 2026 07:18:09 +0000
Message-ID: <491997.patch.e5ff56535f8c@nixpkgs.nixlore.dev>
In-Reply-To: <491997@nixpkgs.nixlore.dev>
References: <491997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491997/commits/e5ff56535f8c26ee14e679f3307451ec3f8726cb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/5.4.nix    | 4 ++--
 pkgs/development/tools/ocaml/merlin/4.x.nix | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/5.4.nix b/pkgs/development/compilers/ocaml/5.4.nix
index 966b24944e90..0ba67d5a77e8 100644
--- a/pkgs/development/compilers/ocaml/5.4.nix
+++ b/pkgs/development/compilers/ocaml/5.4.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   major_version = "5";
   minor_version = "4";
-  patch_version = "0";
-  sha256 = "sha256-36qKLhHHmbwXZdi+9EkRQG7l9IAwJxkDgqk5+IyRImY=";
+  patch_version = "1";
+  sha256 = "sha256-seKXrcGGY1VAdY6wZMf6sCVZiuRDbzuXZ+UCUYi04Ks=";
 }
diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 9fbedf1c7b9f..704ea74e0ec0 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -31,6 +31,7 @@
       "5.2.1" = "5.3-502";
       "5.3.0" = "5.6-503";
       "5.4.0" = "5.6-504";
+      "5.4.1" = "5.6-504";
     }
     ."${ocaml.version}",
 }:
