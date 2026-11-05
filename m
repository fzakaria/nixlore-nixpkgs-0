From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages=5F4=5F14.patdiff:_0.16.0_=E2=86=92_0.?= =?utf-8?q?16.1?=
Date: Thu, 05 Nov 2026 18:21:36 +0000
Message-ID: <583715.patch.ed317976977d@nixpkgs.nixlore.dev>
In-Reply-To: <583715@nixpkgs.nixlore.dev>
References: <583715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583715/commits/ed317976977d0ae041df10fae590ab34d57c25df
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/janestreet/0.16.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.16.nix b/pkgs/development/ocaml-modules/janestreet/0.16.nix
index 29cc45423c8a..15d4e6b8d927 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.16.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.16.nix
@@ -912,7 +912,8 @@ with self;
 
   patdiff = janePackage {
     pname = "patdiff";
-    hash = "sha256-iVRYKgVBBJws3ZlUwnZt52bIydMtzV7a2R5mjksQAps=";
+    version = "0.16.1";
+    hash = "sha256-1AXozxcpKzNJVYuFUtQKSMfJC49+iPgJg5LPnlBv4l8=";
 
     # Used by patdiff-git-wrapper.  Providing it here also causes the shebang
     # line to be automatically patched.
@@ -920,7 +921,6 @@ with self;
     propagatedBuildInputs = [
       core_unix
       patience_diff
-      ocaml_pcre
     ];
     meta = {
       description = "File Diff using the Patience Diff algorithm";
