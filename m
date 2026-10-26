From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocaml:_5.5.1_=E2=86=92_5.5.2?=
Date: Mon, 26 Oct 2026 09:22:20 +0000
Message-ID: <579153.patch.2b2bf40de26b@nixpkgs.nixlore.dev>
In-Reply-To: <579153@nixpkgs.nixlore.dev>
References: <579153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579153/commits/2b2bf40de26b229db832339f0025c68ab4e1b7ad
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/5.5.nix    | 4 ++--
 pkgs/development/tools/ocaml/merlin/4.x.nix | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/5.5.nix b/pkgs/development/compilers/ocaml/5.5.nix
index 704a00a50cfa..6534b6810e3e 100644
--- a/pkgs/development/compilers/ocaml/5.5.nix
+++ b/pkgs/development/compilers/ocaml/5.5.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   major_version = "5";
   minor_version = "5";
-  patch_version = "1";
-  sha256 = "sha256-zQqXvb/JnwD1P07khJGWTHNievsJ7Y5N4jC6RIij1rk=";
+  patch_version = "2";
+  sha256 = "sha256-VQPhuq2LYl2jXx/nHUdVgBT6NiU65fGiLMOhj6sEHg0=";
 }
diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index b8b250bcb330..947c7a99aa5f 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -36,6 +36,7 @@
       "5.4.1" = "5.7.1-504";
       "5.5.0" = "5.8-505";
       "5.5.1" = "5.8-505";
+      "5.5.2" = "5.8-505";
     }
     ."${ocaml.version}",
 }:
