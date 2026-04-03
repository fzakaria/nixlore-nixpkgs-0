From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: 0.2-unstable-2026-03-16 -> 0.2-unstable-2026-04-01
Date: Fri, 03 Apr 2026 01:02:57 +0000
Message-ID: <506178.patch.69438c1d4f09@nixpkgs.nixlore.dev>
In-Reply-To: <506178@nixpkgs.nixlore.dev>
References: <506178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506178/commits/69438c1d4f09fb9815d74880a0bd9669044525ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index e707ef8698af..76acc5d52089 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage {
   pname = "owi";
-  version = "0.2-unstable-2026-03-16";
+  version = "0.2-unstable-2026-04-01";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "7fb7af27025501c732d8dda903865b47bc5d4901";
+    rev = "f109b9a448771c2877d8f52b38a01edb4c0591b1";
     fetchSubmodules = true;
-    hash = "sha256-aRNJiW6UTcpJU3fIcEQB3gujmAxsp2dwR1hFeWJrhzs=";
+    hash = "sha256-Ubw7LCum/lNgBphCHo8FdW1qRMU1lKX1c9eIKxRv56I=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
