From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Package.jaxtyping: update repo owner
Date: Mon, 05 Jan 2026 11:12:26 +0000
Message-ID: <477110.patch.3be8a68ad3aa@nixpkgs.nixlore.dev>
In-Reply-To: <477110@nixpkgs.nixlore.dev>
References: <477110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477110/commits/3be8a68ad3aa8306cad31c702c44072b344a602f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxtyping/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
index bb00d1d1a293..8390583865b8 100644
--- a/pkgs/development/python-modules/jaxtyping/default.nix
+++ b/pkgs/development/python-modules/jaxtyping/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "google";
+    owner = "patrick-kidger";
     repo = "jaxtyping";
     tag = "v${finalAttrs.version}";
     hash = "sha256-0Vt6UD1xQkwve6yDVi5XQCoJ/IsJWHCkGesj66myQq4=";
@@ -67,7 +67,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Type annotations and runtime checking for JAX arrays and PyTrees";
-    homepage = "https://github.com/google/jaxtyping";
+    homepage = "https://github.com/patrick-kidger/jaxtyping";
     changelog = "https://github.com/patrick-kidger/jaxtyping/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
