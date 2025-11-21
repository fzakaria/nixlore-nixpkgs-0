From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.lwt=5Freact:_1.1.5_=E2=86=92_1.2.0?=
Date: Fri, 21 Nov 2025 15:00:30 +0000
Message-ID: <463776.patch.83e5ba6ec427@nixpkgs.nixlore.dev>
In-Reply-To: <463776@nixpkgs.nixlore.dev>
References: <463776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463776/commits/83e5ba6ec427914a5f5058d679a907c261447c2c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lwt_react/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwt_react/default.nix b/pkgs/development/ocaml-modules/lwt_react/default.nix
index c9d7bed9f6ae..b33f98fb80e8 100644
--- a/pkgs/development/ocaml-modules/lwt_react/default.nix
+++ b/pkgs/development/ocaml-modules/lwt_react/default.nix
@@ -8,15 +8,13 @@
 
 buildDunePackage {
   pname = "lwt_react";
-  version = "1.1.5";
-
-  useDune2 = true;
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "ocsigen";
     repo = "lwt";
-    rev = "5.5.0";
-    sha256 = "sha256:1jbjz2rsz3j56k8vh5qlmm87hhkr250bs2m3dvpy9vsri8rkzj9z";
+    tag = "5.6.0";
+    hash = "sha256-DLQupCkZ14kOuSQatbb7j07I+jvvDCKpdlaR3rijT4s=";
   };
 
   nativeBuildInputs = [ cppo ];
