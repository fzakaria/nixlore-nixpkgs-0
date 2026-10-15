From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.digestif: 1.3.1 -> 1.4.0
Date: Thu, 15 Oct 2026 16:24:45 +0000
Message-ID: <574520.patch.f89d58e2229a@nixpkgs.nixlore.dev>
In-Reply-To: <574520@nixpkgs.nixlore.dev>
References: <574520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574520/commits/f89d58e2229a45a07725e9750a4ec3b878c1181c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/digestif/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/digestif/default.nix b/pkgs/development/ocaml-modules/digestif/default.nix
index 1903e0ea563b..1500a78d5bb9 100644
--- a/pkgs/development/ocaml-modules/digestif/default.nix
+++ b/pkgs/development/ocaml-modules/digestif/default.nix
@@ -10,11 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "digestif";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/digestif/releases/download/v${finalAttrs.version}/digestif-${finalAttrs.version}.tbz";
-    hash = "sha256-OSeUmlbUNawhBs24OUQAv/mJ1EVn66kDjkfbJmzIhGY=";
+    hash = "sha256-AkfSaRy6DjiC6BlnOZsoQgr1eIG2XLZRyVQnoWAeYbM=";
   };
 
   propagatedBuildInputs = [ eqaf ];
