From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.earlybird:_1.3.4_=E2=86=92_1.3.5?=
Date: Mon, 02 Mar 2026 13:28:53 +0000
Message-ID: <495832.patch.6d7eb01b5587@nixpkgs.nixlore.dev>
In-Reply-To: <495832@nixpkgs.nixlore.dev>
References: <495832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495832/commits/6d7eb01b55870f0bd47e3ef4c3e9a64a32d9b04b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8fa92dbc19e66d364827f39c3a76d5475f95a77)
---
 pkgs/development/ocaml-modules/earlybird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/earlybird/default.nix b/pkgs/development/ocaml-modules/earlybird/default.nix
index 1f8aad31337b..8be2694561da 100644
--- a/pkgs/development/ocaml-modules/earlybird/default.nix
+++ b/pkgs/development/ocaml-modules/earlybird/default.nix
@@ -20,7 +20,7 @@
 
 buildDunePackage rec {
   pname = "earlybird";
-  version = "1.3.4";
+  version = "1.3.5";
 
   minimalOCamlVersion = "4.12";
 
@@ -28,7 +28,7 @@ buildDunePackage rec {
     owner = "hackwaly";
     repo = "ocamlearlybird";
     tag = version;
-    hash = "sha256-uwx8N4GDs7NT2fEmNlvdBe2cIZGVPQpoaiiKROFa+kk=";
+    hash = "sha256-QDRtuphOb02L75JyCF9K1NqvIdtWlfefeLG3HmJVHW4=";
   };
 
   nativeBuildInputs = [ menhir ];
