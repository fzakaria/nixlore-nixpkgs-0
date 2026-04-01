From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cmaes: 0.12.0 -> 0.13.0
Date: Wed, 01 Apr 2026 19:13:34 +0000
Message-ID: <505774.patch.67491728a711@nixpkgs.nixlore.dev>
In-Reply-To: <505774@nixpkgs.nixlore.dev>
References: <505774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505774/commits/67491728a711d4bfc3122f66d627d8e9bc043160
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmaes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmaes/default.nix b/pkgs/development/python-modules/cmaes/default.nix
index d7607edecd9f..c268908f0980 100644
--- a/pkgs/development/python-modules/cmaes/default.nix
+++ b/pkgs/development/python-modules/cmaes/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "cmaes";
-  version = "0.12.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CyberAgentAILab";
     repo = "cmaes";
     tag = "v${version}";
-    hash = "sha256-Ev3Nes0iJIhndWfVzDVLpoV4TIFaHMOEUgPPdlyU0+s=";
+    hash = "sha256-sH5iJ9iSWLniIRzKsUC9ODlmifIuJoIAkOPpmAQ6Hrs=";
   };
 
   nativeBuildInputs = [ setuptools ];
