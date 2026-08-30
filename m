From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.smtml: 0.28.0 -> 0.32.0
Date: Sun, 30 Aug 2026 15:37:59 +0000
Message-ID: <558087.patch.fa96b62ea8b7@nixpkgs.nixlore.dev>
In-Reply-To: <558087@nixpkgs.nixlore.dev>
References: <558087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558087/commits/fa96b62ea8b78481c28ecf7b26235c0b795c6a46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/smtml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
index 2de1bee2a8a0..5c56a33717ce 100644
--- a/pkgs/development/ocaml-modules/smtml/default.nix
+++ b/pkgs/development/ocaml-modules/smtml/default.nix
@@ -31,13 +31,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "smtml";
-  version = "0.28.0";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "formalsec";
     repo = "smtml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TZMBUnw1AtsVUfLLQJ/gs0CBtnphBiREH99QP3VuAL0=";
+    hash = "sha256-hM0N8d7MRXublMRJezQqA5St+aUzNsLe2lJbv1gpi0Q=";
   };
 
   minimalOCamlVersion = "4.14";
