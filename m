From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patdiff: remove unused ocaml_pcre dependency
Date: Thu, 05 Nov 2026 18:21:35 +0000
Message-ID: <583715.patch.2c2b41d0154e@nixpkgs.nixlore.dev>
In-Reply-To: <583715@nixpkgs.nixlore.dev>
References: <583715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583715/commits/2c2b41d0154eb6de52235789b991010dc2e0c323
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patdiff 0.17 no longer depends on the ocaml_pcre library
---
 pkgs/development/ocaml-modules/janestreet/0.17.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index e37d9c284622..7923d66f1f49 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -1028,7 +1028,6 @@ with self;
     propagatedBuildInputs = [
       core_unix
       patience_diff
-      ocaml_pcre
     ];
     meta = {
       description = "File Diff using the Patience Diff algorithm";
