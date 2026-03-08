From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: 5.1.2 -> 5.1.9
Date: Sun, 08 Mar 2026 14:28:33 +0000
Message-ID: <497917.patch.b6e923fd065a@nixpkgs.nixlore.dev>
In-Reply-To: <497917@nixpkgs.nixlore.dev>
References: <497917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497917/commits/b6e923fd065aa1beedf80063219f175a51dfc408
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 602b12276abf..e302ddc1f0ba 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "exegol";
-  version = "5.1.2";
+  version = "5.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ThePorgs";
     repo = "Exegol";
     tag = version;
-    hash = "sha256-eoOCVYKHWPsaSxdOF3FTg6dS5JdTSlfNTM6Hrf6KTlc=";
+    hash = "sha256-nYtJkLpg7kaaENodSNJ9lf91/ry+jR+QuKjM0P39qIw=";
   };
 
   build-system = with python3Packages; [ pdm-backend ];
@@ -73,6 +73,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       _0b11stan
       charB66
+      macbucheron
     ];
   };
 }
