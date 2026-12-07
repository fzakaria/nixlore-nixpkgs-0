From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.ocaml-sat-solvers:_0.8_=E2=86=92_1.1?=
Date: Mon, 07 Dec 2026 10:51:46 +0000
Message-ID: <598712.patch.b86dac312197@nixpkgs.nixlore.dev>
In-Reply-To: <598712@nixpkgs.nixlore.dev>
References: <598712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598712/commits/b86dac312197591186bd1e6fdb20041a8a8335e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/ocaml-sat-solvers/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix b/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
index de01cc501428..d40131fc0985 100644
--- a/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-sat-solvers/default.nix
@@ -7,13 +7,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ocaml-sat-solvers";
-  version = "0.8";
-
-  minimalOCamlVersion = "4.05";
+  version = "1.1";
 
   src = fetchurl {
     url = "https://github.com/tcsprojects/ocaml-sat-solvers/releases/download/v${finalAttrs.version}/ocaml-sat-solvers-${finalAttrs.version}.tbz";
-    hash = "sha256-1eXzuY6rrrjdEG/XnkJe4o9zAcUvfTVFO1+ZIzcgpOU=";
+    hash = "sha256-wq02EoW3vcrjci0FFDbFVCMepuJQTSPPoXfw3S6sAZo=";
   };
 
   propagatedBuildInputs = [ minisat ];
