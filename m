From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ppxlib:_0.37.0_=E2=86=92_0.38.0?=
Date: Fri, 27 Mar 2026 06:27:06 +0000
Message-ID: <503964.patch.30d92a410a01@nixpkgs.nixlore.dev>
In-Reply-To: <503964@nixpkgs.nixlore.dev>
References: <503964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503964/commits/30d92a410a019b53abd4cfc32375cc08e82afccf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ppxlib/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
index 0d5d2dfb7c15..cee4f4c7c619 100644
--- a/pkgs/development/ocaml-modules/ppxlib/default.nix
+++ b/pkgs/development/ocaml-modules/ppxlib/default.nix
@@ -9,7 +9,7 @@
       if lib.versionAtLeast ocaml.version "4.08" then
         if lib.versionAtLeast ocaml.version "4.11" then
           if lib.versionAtLeast ocaml.version "5.03" then
-            if lib.versionAtLeast ocaml.version "5.04" then "0.37.0" else "0.36.2"
+            if lib.versionAtLeast ocaml.version "5.04" then "0.38.0" else "0.36.2"
           else
             "0.34.0"
         else
@@ -100,7 +100,10 @@ let
       };
       "0.37.0" = {
         sha256 = "sha256-LiI4N+fOzDvISkMkMsCnL04dW+kWXJwzdy8VbbhdsLM=";
-        min_version = "4.08";
+        max_version = "5.5";
+      };
+      "0.38.0" = {
+        sha256 = "sha256-ieBJsxAvZnCiE9NNgC6jqw/FMKiVnS8aHo24MAY0KaM=";
       };
     }
     ."${version}";
