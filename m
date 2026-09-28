From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_046/100]_ocaml:_5.5.0_=E2=86=92_5.5.1?=
Date: Mon, 28 Sep 2026 12:53:47 +0000
Message-ID: <567863.patch.413a7e8d2e0b@nixpkgs.nixlore.dev>
In-Reply-To: <567863@nixpkgs.nixlore.dev>
References: <567863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567863/commits/413a7e8d2e0b05c3ced367a1403fc8813f32df5c
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/5.5.nix    | 4 ++--
 pkgs/development/tools/ocaml/merlin/4.x.nix | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/5.5.nix b/pkgs/development/compilers/ocaml/5.5.nix
index 8ed4b494db7c..704a00a50cfa 100644
--- a/pkgs/development/compilers/ocaml/5.5.nix
+++ b/pkgs/development/compilers/ocaml/5.5.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   major_version = "5";
   minor_version = "5";
-  patch_version = "0";
-  sha256 = "sha256-/MauZl0exR1SUQ6qx4NKhqmAa/WiWLt8ynhzP8zwFbo=";
+  patch_version = "1";
+  sha256 = "sha256-zQqXvb/JnwD1P07khJGWTHNievsJ7Y5N4jC6RIij1rk=";
 }
diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 5358e4aed773..b8b250bcb330 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -35,6 +35,7 @@
       "5.4.0" = "5.7.1-504";
       "5.4.1" = "5.7.1-504";
       "5.5.0" = "5.8-505";
+      "5.5.1" = "5.8-505";
     }
     ."${ocaml.version}",
 }:
