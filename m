From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.uring:_2.15.1_=E2=86=92_2.15.2?=
Date: Thu, 03 Dec 2026 20:32:21 +0000
Message-ID: <597199.patch.8294a4324549@nixpkgs.nixlore.dev>
In-Reply-To: <597199@nixpkgs.nixlore.dev>
References: <597199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597199/commits/8294a432454991d0f765499d10a1feceb0fcb132
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3cfe93406551208082c66f63d73e04105d34621)
---
 pkgs/development/ocaml-modules/uring/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 9ec0d2853e7b..0f5ef7f2572c 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -3,7 +3,7 @@
   ocaml,
   version ?
     if lib.versionAtLeast ocaml.version "5.2" then
-      "2.15.1"
+      "2.15.2"
     else if lib.versionAtLeast ocaml.version "5.1" then
       "2.14.0"
     else
@@ -29,9 +29,9 @@ let
         minimalOCamlVersion = "5.1.0";
         hash = "sha256-U6B3/ExryC7WLYj1iIUHoXZQluFE56Rf3dwOpux/qIE=";
       };
-      "2.15.1" = {
+      "2.15.2" = {
         minimalOCamlVersion = "5.2.0";
-        hash = "sha256-j7ivQPKDbOIqjycknQsSI+eQjrAv3U66tWmEIUTdwLE=";
+        hash = "sha256-zJxaSUKEF8DxNxFZ3m8yjvokdyY7NFl+ls0f4B6ePpA=";
       };
     }
     .${version};
