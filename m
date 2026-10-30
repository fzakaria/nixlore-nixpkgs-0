From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocsigen-ppx-rpc: 1.1 -> 2.0
Date: Fri, 30 Oct 2026 14:55:00 +0000
Message-ID: <581003.patch.863823556968@nixpkgs.nixlore.dev>
In-Reply-To: <581003@nixpkgs.nixlore.dev>
References: <581003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581003/commits/8638235569685a886274421dc8cb6ba605c5986a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
index 289c43c206fe..693bec538b77 100644
--- a/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-ppx-rpc/default.nix
@@ -3,7 +3,7 @@
   buildDunePackage,
   fetchFromGitHub,
   ppxlib,
-  version ? if lib.versionAtLeast ppxlib.version "0.36.0" then "1.1" else "1.0",
+  version ? if lib.versionAtLeast ppxlib.version "0.36.0" then "2.0" else "1.0",
 }:
 
 buildDunePackage {
@@ -17,7 +17,7 @@ buildDunePackage {
     hash =
       {
         "1.0" = "sha256:0qgasd89ayamgl2rfyxsipznmwa3pjllkyq9qg0g1f41h8ixpsfh";
-        "1.1" = "sha256-YjRB0cem+iDnQIIQcHI6vo5crSxAGNGM65qyG3lTtkE=";
+        "2.0" = "sha256-W5CBBderCFV6tSSryJgL9Y6Quw8FH3VkPhZVsD05GRU=";
       }
       ."${version}";
   };
