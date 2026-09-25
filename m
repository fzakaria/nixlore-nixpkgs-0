From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-deepseek: 1.1.0 -> 1.1.1
Date: Fri, 25 Sep 2026 09:37:29 +0000
Message-ID: <566779.patch.1444b6f78a49@nixpkgs.nixlore.dev>
In-Reply-To: <566779@nixpkgs.nixlore.dev>
References: <566779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566779/commits/1444b6f78a4900260ff9c198c10aa16554062963
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/langchain-deepseek/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-deepseek/default.nix b/pkgs/development/python-modules/langchain-deepseek/default.nix
index 419cc2b06599..75805ba711e6 100644
--- a/pkgs/development/python-modules/langchain-deepseek/default.nix
+++ b/pkgs/development/python-modules/langchain-deepseek/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-deepseek";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-deepseek==${version}";
-    hash = "sha256-IHWTArtJB/CLIk0tKirRxUPcdJiqf1NDXn5Y+HBYv/g=";
+    hash = "sha256-vqH1kuFxgujQ6Xe1nay1QBEd0uG0XtZvPt1FWxtLJyQ=";
   };
 
   sourceRoot = "${src.name}/libs/partners/deepseek";
