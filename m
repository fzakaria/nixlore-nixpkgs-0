From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.uring:_2.15.0_=E2=86=92_2.15.1?=
Date: Fri, 06 Nov 2026 14:42:36 +0000
Message-ID: <584039.patch.bba72f74cd05@nixpkgs.nixlore.dev>
In-Reply-To: <584039@nixpkgs.nixlore.dev>
References: <584039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584039/commits/bba72f74cd05d254bda1a6aac24f770ad6e053c1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uring/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 2085401e0f35..0d492d77262e 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -3,7 +3,7 @@
   ocaml,
   version ?
     if lib.versionAtLeast ocaml.version "5.2" then
-      "2.15.0"
+      "2.15.1"
     else if lib.versionAtLeast ocaml.version "5.1" then
       "2.14.0"
     else
@@ -29,9 +29,9 @@ let
         minimalOCamlVersion = "5.1.0";
         hash = "sha256-U6B3/ExryC7WLYj1iIUHoXZQluFE56Rf3dwOpux/qIE=";
       };
-      "2.15.0" = {
+      "2.15.1" = {
         minimalOCamlVersion = "5.2.0";
-        hash = "sha256-MK1F5tTbvZT5MkyZrz28+nj4+Yo8VxdxCBDHghUdMYY=";
+        hash = "sha256-j7ivQPKDbOIqjycknQsSI+eQjrAv3U66tWmEIUTdwLE=";
       };
     }
     .${version};
