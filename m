From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyprojectize: 1a7 -> 1.dev2
Date: Tue, 12 May 2026 09:34:48 +0000
Message-ID: <519316.patch.bda03f5423e4@nixpkgs.nixlore.dev>
In-Reply-To: <519316@nixpkgs.nixlore.dev>
References: <519316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519316/commits/bda03f5423e408bbab9b9a250de6a8d7bf02663b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyprojectize/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyprojectize/package.nix b/pkgs/by-name/py/pyprojectize/package.nix
index 34c79adaf4a2..49c08876beb8 100644
--- a/pkgs/by-name/py/pyprojectize/package.nix
+++ b/pkgs/by-name/py/pyprojectize/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pyprojectize";
-  version = "1a7";
+  version = "1.dev2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hroncok";
     repo = "pyprojectize";
     tag = finalAttrs.version;
-    hash = "sha256-MVA8Mx+jpPrNB099BfAxGBfZWyvFTYR8q0vyspj7jSY=";
+    hash = "sha256-nqvlxcLOERr2JY4ArlSa3plptVM7YtHFMShQ95KJuqk=";
   };
 
   build-system = with python3.pkgs; [
