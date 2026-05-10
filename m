From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.commandlines: 0.4.1 -> .0.2.1
Date: Sun, 10 May 2026 06:29:54 +0000
Message-ID: <518600.patch.2b1c5ace914e@nixpkgs.nixlore.dev>
In-Reply-To: <518600@nixpkgs.nixlore.dev>
References: <518600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518600/commits/2b1c5ace914e087a6e3f1516430913407f8edfa2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commandlines/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/commandlines/default.nix b/pkgs/development/python-modules/commandlines/default.nix
index 65f85c9110bd..ac83c55863b4 100644
--- a/pkgs/development/python-modules/commandlines/default.nix
+++ b/pkgs/development/python-modules/commandlines/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "commandlines";
-  version = "0.4.1";
+  version = ".0.2.1";
   format = "setuptools";
 
   # PyPI source tarballs omit tests, fetch from Github instead
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "chrissimpkins";
     repo = "commandlines";
     rev = "v${version}";
-    hash = "sha256-x3iUeOTAaTKNW5Y5foMPMJcWVxu52uYZoY3Hhe3UvQ4=";
+    hash = "sha256-+zZOexTbOaAg3IXKR6uqKZizV7N4UvDrhSS9FR40GEA=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
