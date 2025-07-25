From: "Sora Morimoto" <sora@morimoto.io>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ppxlib:_0.33.0_=E2=86=92_0.36.1?=
Date: Fri, 25 Jul 2025 18:47:50 +0000
Message-ID: <428420.patch.50aa4d9fd9c8@nixpkgs.nixlore.dev>
In-Reply-To: <428420@nixpkgs.nixlore.dev>
References: <428420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428420/commits/50aa4d9fd9c82e06e10bc7e8d59c30cc36031552
X-GitHub-Login: smorimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sora Morimoto <sora@morimoto.io>
---
 pkgs/development/ocaml-modules/ppxlib/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
index d0ca29f18d12..b760602fd942 100644
--- a/pkgs/development/ocaml-modules/ppxlib/default.nix
+++ b/pkgs/development/ocaml-modules/ppxlib/default.nix
@@ -6,7 +6,7 @@
   version ?
     if lib.versionAtLeast ocaml.version "4.07" then
       if lib.versionAtLeast ocaml.version "4.08" then
-        if lib.versionAtLeast ocaml.version "4.11" then "0.33.0" else "0.24.0"
+        if lib.versionAtLeast ocaml.version "4.11" then "0.36.1" else "0.24.0"
       else
         "0.15.0"
     else
@@ -84,6 +84,11 @@ let
         sha256 = "sha256-/6RO9VHyO3XiHb1pijAxBDE4Gq8UC5/kuBwucKLSxjo=";
         min_version = "4.07";
       };
+      "0.36.1" = {
+        sha256 = "sha256-YVK6w+6hhUQWpDWmL6QHpAKr80e+YjwkH79GSA5x77M=";
+        min_version = "4.08";
+        max_version = "5.4";
+      };
     }
     ."${version}";
 in
