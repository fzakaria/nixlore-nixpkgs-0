From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_tools_versioned: fix license
Date: Fri, 25 Sep 2026 10:56:50 +0000
Message-ID: <566807.patch.5faffb85b92c@nixpkgs.nixlore.dev>
In-Reply-To: <566807@nixpkgs.nixlore.dev>
References: <566807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566807/commits/5faffb85b92c425510f983c11860e673fcaaf662
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix b/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
index 5d4e4366e4d5..0fa33aeb92b7 100644
--- a/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_tools_versioned/default.nix
@@ -23,7 +23,7 @@ buildDunePackage (finalAttrs: {
   meta = {
     homepage = "https://github.com/let-def/ppx_tools_versioned";
     description = "Tools for authors of syntactic tools (such as ppx rewriters)";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 })
