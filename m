From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cmaes: 0.13.0 -> 0.13.1
Date: Fri, 28 Aug 2026 16:58:47 +0000
Message-ID: <557447.patch.1d8ec427115b@nixpkgs.nixlore.dev>
In-Reply-To: <557447@nixpkgs.nixlore.dev>
References: <557447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557447/commits/1d8ec427115bc647216691d39b80080d5f679cf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmaes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmaes/default.nix b/pkgs/development/python-modules/cmaes/default.nix
index c268908f0980..7b01499cf8f2 100644
--- a/pkgs/development/python-modules/cmaes/default.nix
+++ b/pkgs/development/python-modules/cmaes/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "cmaes";
-  version = "0.13.0";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CyberAgentAILab";
     repo = "cmaes";
     tag = "v${version}";
-    hash = "sha256-sH5iJ9iSWLniIRzKsUC9ODlmifIuJoIAkOPpmAQ6Hrs=";
+    hash = "sha256-GzBAymSb6frMXvHtd1Xl5gK62pYuXKd3XU9TLhe+sJ4=";
   };
 
   nativeBuildInputs = [ setuptools ];
