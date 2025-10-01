From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocp-indent: 1.8.2 -> 1.9.0
Date: Wed, 01 Oct 2025 19:45:48 +0000
Message-ID: <447817.patch.3da9c6b037c8@nixpkgs.nixlore.dev>
In-Reply-To: <447817@nixpkgs.nixlore.dev>
References: <447817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447817/commits/3da9c6b037c88d3006766010b19486ac79bdbbd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocp-indent/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocp-indent/default.nix b/pkgs/development/tools/ocaml/ocp-indent/default.nix
index 73c834c6624f..21ff45f76d0d 100644
--- a/pkgs/development/tools/ocaml/ocp-indent/default.nix
+++ b/pkgs/development/tools/ocaml/ocp-indent/default.nix
@@ -7,19 +7,17 @@
 }:
 
 buildDunePackage rec {
-  version = "1.8.2";
+  version = "1.9.0";
   pname = "ocp-indent";
 
-  duneVersion = "3";
-
   src = fetchFromGitHub {
     owner = "OCamlPro";
     repo = "ocp-indent";
-    rev = version;
-    sha256 = "sha256-IyvURw/6R0eKrnahV1fqLV0iIeypykrmxDbliECgbLc=";
+    tag = version;
+    hash = "sha256-71dbZ8c842MYZfHad6RT0E48JlgzJSHnQgLVA5dGLv8=";
   };
 
-  minimalOCamlVersion = "4.03";
+  minimalOCamlVersion = "4.08";
 
   buildInputs = [ cmdliner ];
   propagatedBuildInputs = [ findlib ];
