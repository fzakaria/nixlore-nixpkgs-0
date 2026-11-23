From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cma: 4.5.0 -> 4.6.0
Date: Mon, 23 Nov 2026 12:54:49 +0000
Message-ID: <592111.patch.ede56cd0ed64@nixpkgs.nixlore.dev>
In-Reply-To: <592111@nixpkgs.nixlore.dev>
References: <592111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592111/commits/ede56cd0ed64843c1cfc39b26ef62c38cc27bc9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix
index 7aa6272267e3..cb2bcad74351 100644
--- a/pkgs/development/python-modules/cma/default.nix
+++ b/pkgs/development/python-modules/cma/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cma";
-  version = "4.5.0";
+  version = "4.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CMA-ES";
     repo = "pycma";
     tag = "r${finalAttrs.version}";
-    hash = "sha256-54atJuPFTczLN4piSLh84+W0GKJ1u/LgurZZpRrQZe4=";
+    hash = "sha256-qpPtqFHmAzAdNdDenPXGoFMeEv+MUi5WeRjkWE4UBik=";
   };
 
   build-system = [ setuptools ];
