From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.oui: 0-unstable-2025-10-08 -> 0-unstable-2025-11-20
Date: Thu, 16 Apr 2026 11:45:37 +0000
Message-ID: <510567.patch.37f90343ac70@nixpkgs.nixlore.dev>
In-Reply-To: <510567@nixpkgs.nixlore.dev>
References: <510567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510567/commits/37f90343ac70c1c8d5c6aaf4f366b79c919e9769
X-GitHub-Login: kit-ty-kate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee68d7c6eeae34c4bb8d757050d9c63d0ec921bd)
---
 pkgs/development/ocaml-modules/oui/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/oui/default.nix b/pkgs/development/ocaml-modules/oui/default.nix
index 98c9d2e12c73..61515bc7968d 100644
--- a/pkgs/development/ocaml-modules/oui/default.nix
+++ b/pkgs/development/ocaml-modules/oui/default.nix
@@ -15,15 +15,15 @@
 
 buildDunePackage (finalAttrs: {
   pname = "oui";
-  version = "0-unstable-2025-10-08";
+  version = "0-unstable-2025-12-02";
 
-  minimalOCamlVersion = "4.10";
+  minimalOCamlVersion = "4.13";
 
   src = fetchFromGitHub {
     owner = "OCamlPro";
     repo = "ocaml-universal-installer";
-    rev = "2fe2e33c3f8e1744fdd4dab04458043451bf9f62";
-    hash = "sha256-ALQIQ3Ab1Gs2xST9OwsO5IxixzgKlUg7uHZvfHMbv7Q=";
+    rev = "202dae889c4850674f7b40ca8d541f98afa2ba0f";
+    hash = "sha256-pwvp6bJF18NzKh/JSet05VHoJNZ7FKr0Hsi/RJ/TK4U=";
   };
 
   nativeBuildInputs = [
