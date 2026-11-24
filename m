From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dockerfile: 8.4.7 -> 8.4.8
Date: Tue, 24 Nov 2026 14:47:34 +0000
Message-ID: <592607.patch.9ba1ad653a09@nixpkgs.nixlore.dev>
In-Reply-To: <592607@nixpkgs.nixlore.dev>
References: <592607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592607/commits/9ba1ad653a09612c0fef9ecc32b577b70e24325d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dockerfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dockerfile/default.nix b/pkgs/development/ocaml-modules/dockerfile/default.nix
index aa8e5b45650f..7f367e092ed2 100644
--- a/pkgs/development/ocaml-modules/dockerfile/default.nix
+++ b/pkgs/development/ocaml-modules/dockerfile/default.nix
@@ -10,13 +10,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "dockerfile";
-  version = "8.4.7";
+  version = "8.4.8";
 
   src = fetchFromGitHub {
     owner = "ocurrent";
     repo = "ocaml-dockerfile";
     tag = finalAttrs.version;
-    hash = "sha256-v4oNYCV2Ggi57pGdYxWFczilcV1IAjhqZAncewWhVeo=";
+    hash = "sha256-iGtTJL+cTaISMsEk0j3bBzSg0T6+Oiisj6F8P8hppdU=";
   };
 
   propagatedBuildInputs = [
