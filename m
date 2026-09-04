From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] ocamlPackages.mirage: 4.10.2 -> 4.11.2
Date: Fri, 04 Sep 2026 14:59:00 +0000
Message-ID: <559923.patch.0e2a76be71c6@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/0e2a76be71c641ce2fba78de7d7c743a5d04bc02
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage/runtime.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mirage/runtime.nix b/pkgs/development/ocaml-modules/mirage/runtime.nix
index 002ab19e65b8..d9d04cfcf8cf 100644
--- a/pkgs/development/ocaml-modules/mirage/runtime.nix
+++ b/pkgs/development/ocaml-modules/mirage/runtime.nix
@@ -11,13 +11,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mirage-runtime";
-  version = "4.10.2";
+  version = "4.11.2";
   src = fetchurl {
     url = "https://github.com/mirage/mirage/releases/download/v${finalAttrs.version}/mirage-${finalAttrs.version}.tbz";
-    hash = "sha256:4184cbc7e51b0dcdcf4345c98818c34129ff42879ef091e54849faa57b29d397";
+    hash = "sha256-LL15JPgtha2O1rqy+NyV5r0VpyNTIZO1avAYE6sgsac=";
   };
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.13";
 
   propagatedBuildInputs = [
     cmdliner
