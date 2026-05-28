From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.arp:_4.0.0_=E2=86=92_4.1.0?=
Date: Thu, 28 May 2026 14:24:55 +0000
Message-ID: <525225.patch.abb378034d7f@nixpkgs.nixlore.dev>
In-Reply-To: <525225@nixpkgs.nixlore.dev>
References: <525225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525225/commits/abb378034d7f910ed3a54763031efd5b66877772
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71af050348310ccde5f2641159ce931b1c18feff)
---
 pkgs/development/ocaml-modules/arp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/arp/default.nix b/pkgs/development/ocaml-modules/arp/default.nix
index c6a18ad87d88..72ffe195a89f 100644
--- a/pkgs/development/ocaml-modules/arp/default.nix
+++ b/pkgs/development/ocaml-modules/arp/default.nix
@@ -8,6 +8,7 @@
   ethernet,
   ipaddr,
   logs,
+  lru,
   lwt,
   macaddr,
   mirage-sleep,
@@ -18,21 +19,20 @@
 
 buildDunePackage (finalAttrs: {
   pname = "arp";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/arp/releases/download/v${finalAttrs.version}/arp-${finalAttrs.version}.tbz";
-    hash = "sha256-C2Bh/2NwZqCJEidCnkhwRMoW3AsbQtvwdFh9IiJkDaU=";
+    hash = "sha256-AvjxveUgSRBNhZQvCp1oa+JfEXSIronECk4nNos8hl0=";
   };
 
-  minimalOCamlVersion = "4.08";
-
   propagatedBuildInputs = [
     cstruct
     duration
     ethernet
     ipaddr
     logs
+    lru
     lwt
     macaddr
     mirage-sleep
