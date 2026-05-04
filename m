From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.reason-native.src: set license
Date: Mon, 04 May 2026 14:14:29 +0000
Message-ID: <516525.patch.d887cb9758b6@nixpkgs.nixlore.dev>
In-Reply-To: <516525@nixpkgs.nixlore.dev>
References: <516525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516525/commits/d887cb9758b6fbc43d2217202be3474933a5921c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/reasonml/reason-native/blob/master/LICENSE
---
 pkgs/development/ocaml-modules/reason-native/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/ocaml-modules/reason-native/default.nix b/pkgs/development/ocaml-modules/reason-native/default.nix
index 46df185ce87c..fbffaab4ae9a 100644
--- a/pkgs/development/ocaml-modules/reason-native/default.nix
+++ b/pkgs/development/ocaml-modules/reason-native/default.nix
@@ -29,6 +29,9 @@ lib.makeScope newScope (self: {
     # When updating this make sure to also update the `version` above
     rev = "20b1997b6451d9715dfdbeec86a9d274c7430ed8";
     hash = "sha256-96Ucq70eSy6pqh5ne9xoODWe/nPuriZnFAdx0OkLVCs=";
+    meta = {
+      license = lib.licenses.mit;
+    };
   };
 
   cli = self.callPackage ./cli.nix { };
