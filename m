From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: 0.2-unstable-2026-04-01 -> 0.2-unstable-2026-04-08
Date: Sat, 11 Apr 2026 04:49:44 +0000
Message-ID: <508842.patch.b0b0581cc6b9@nixpkgs.nixlore.dev>
In-Reply-To: <508842@nixpkgs.nixlore.dev>
References: <508842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508842/commits/b0b0581cc6b9e186e2ebc2f765596cc97aff71d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 76acc5d52089..7a516efd3dd7 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage {
   pname = "owi";
-  version = "0.2-unstable-2026-04-01";
+  version = "0.2-unstable-2026-04-08";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "f109b9a448771c2877d8f52b38a01edb4c0591b1";
+    rev = "8357ccd5a43d1e2f9d5648a96286c6b8e6b59b37";
     fetchSubmodules = true;
-    hash = "sha256-Ubw7LCum/lNgBphCHo8FdW1qRMU1lKX1c9eIKxRv56I=";
+    hash = "sha256-4QOUX8iwn826g2rB2fwsFZhrzViZsKONXa5yxCFPT/8=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
