From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.sel:_0.8.0_=E2=86=92_0.10.0?=
Date: Fri, 27 Nov 2026 15:46:06 +0000
Message-ID: <594234.patch.40ff8941d556@nixpkgs.nixlore.dev>
In-Reply-To: <594234@nixpkgs.nixlore.dev>
References: <594234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594234/commits/40ff8941d556718579e829c478ca7abee99eed41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/sel/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/sel/default.nix b/pkgs/development/ocaml-modules/sel/default.nix
index 85c456bb6173..27e6ea4969dc 100644
--- a/pkgs/development/ocaml-modules/sel/default.nix
+++ b/pkgs/development/ocaml-modules/sel/default.nix
@@ -8,13 +8,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "sel";
-  version = "0.8.0";
+  version = "0.10.0";
 
-  minimalOCamlVersion = "4.07";
+  minimalOCamlVersion = "4.12";
 
   src = fetchurl {
     url = "https://github.com/gares/sel/releases/download/v${finalAttrs.version}/sel-${finalAttrs.version}.tbz";
-    hash = "sha256-jTAjWdaoioR5+G96qoOY+JXrJY00eF7y7WhGSiFwfqg=";
+    hash = "sha256-kVFDGrrsMK65Ok9WGFh1FgI/mUWt6EVV1ulsxRdhbNo=";
   };
 
   buildInputs = [
