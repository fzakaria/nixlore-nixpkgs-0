From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitizen: 4.9.1 -> 4.10.1
Date: Mon, 17 Nov 2025 07:06:39 +0000
Message-ID: <462499.patch.82ce4fd062bc@nixpkgs.nixlore.dev>
In-Reply-To: <462499@nixpkgs.nixlore.dev>
References: <462499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462499/commits/82ce4fd062bc13515ba7fe0157dabe39a2fb9110
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitizen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commitizen/package.nix b/pkgs/by-name/co/commitizen/package.nix
index 23584dd8a97d..3630e07503a6 100644
--- a/pkgs/by-name/co/commitizen/package.nix
+++ b/pkgs/by-name/co/commitizen/package.nix
@@ -28,14 +28,14 @@ let
 in
 python3Packages.buildPythonPackage rec {
   pname = "commitizen";
-  version = "4.9.1";
+  version = "4.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
     repo = "commitizen";
     tag = "v${version}";
-    hash = "sha256-4hsKCBJHeRjc519h7KO/X8BJhGuw0N6XmC6u+QEiAnc=";
+    hash = "sha256-B4V2UPTEXQNASrwGRZbfFOqPuBIFzBM39a5rAC+Hk5Q=";
   };
 
   pythonRelaxDeps = [
