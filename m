From: "tristanqtn" <tristan.querton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] exegol: refactor
Date: Sun, 26 Jul 2026 12:32:47 +0000
Message-ID: <545934.patch.0438a7b8094c@nixpkgs.nixlore.dev>
In-Reply-To: <545934@nixpkgs.nixlore.dev>
References: <545934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545934/commits/0438a7b8094c8e19e52ac454472518e269ed7b5f
X-GitHub-Login: tristanqtn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index a4e3026ab0cf..d3ac55b8d445 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -50,8 +50,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "exegol" ];
 
-  # No relevant python tests nor --version flag
-  doCheck = false;
+  doCheck = true;
 
   meta = {
     description = "Fully featured and community-driven hacking environment";
