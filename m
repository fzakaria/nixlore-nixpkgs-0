From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.frei0r:_0.1.2_=E2=86=92_0.1.3?=
Date: Fri, 09 Oct 2026 00:48:57 +0000
Message-ID: <571933.patch.2faad591660c@nixpkgs.nixlore.dev>
In-Reply-To: <571933@nixpkgs.nixlore.dev>
References: <571933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571933/commits/2faad591660cfcdee97574111fb686353c4f268f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/frei0r/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/frei0r/default.nix b/pkgs/development/ocaml-modules/frei0r/default.nix
index 499b3277153f..c7e974af8423 100644
--- a/pkgs/development/ocaml-modules/frei0r/default.nix
+++ b/pkgs/development/ocaml-modules/frei0r/default.nix
@@ -9,13 +9,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "frei0r";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-frei0r";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eh/ymZO/3a1z6uvZdnXgma/7AU2NBVs2lddA+R/kuQA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h0GlsSGJX30C7S+Hu4tiyZ5z+/XPesY5aQ6ib5vY1Yk=";
   };
 
   nativeBuildInputs = [ pkg-config ];
