From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dockerfile: 8.4.6 -> 8.4.7
Date: Thu, 12 Nov 2026 04:36:15 +0000
Message-ID: <587019.patch.074e8096a0fa@nixpkgs.nixlore.dev>
In-Reply-To: <587019@nixpkgs.nixlore.dev>
References: <587019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587019/commits/074e8096a0fadb34be3b7977e0c268cfd2ed086b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dockerfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dockerfile/default.nix b/pkgs/development/ocaml-modules/dockerfile/default.nix
index 15534f3dd189..aa8e5b45650f 100644
--- a/pkgs/development/ocaml-modules/dockerfile/default.nix
+++ b/pkgs/development/ocaml-modules/dockerfile/default.nix
@@ -10,13 +10,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "dockerfile";
-  version = "8.4.6";
+  version = "8.4.7";
 
   src = fetchFromGitHub {
     owner = "ocurrent";
     repo = "ocaml-dockerfile";
     tag = finalAttrs.version;
-    hash = "sha256-hE+81KGk9MVM0iVthpaUgE8y9NNmuLUssv4+r2zTX4I=";
+    hash = "sha256-v4oNYCV2Ggi57pGdYxWFczilcV1IAjhqZAncewWhVeo=";
   };
 
   propagatedBuildInputs = [
