From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crewai-core: 1.15.45 -> 1.15.51
Date: Sat, 12 Sep 2026 06:30:48 +0000
Message-ID: <562485.patch.1132fc8c48dc@nixpkgs.nixlore.dev>
In-Reply-To: <562485@nixpkgs.nixlore.dev>
References: <562485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562485/commits/1132fc8c48dc8859b6fc6fbf0d3ae1810535d9e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crewai-core/default.nix b/pkgs/development/python-modules/crewai-core/default.nix
index 714b7579bd1e..84a3c0c9416b 100644
--- a/pkgs/development/python-modules/crewai-core/default.nix
+++ b/pkgs/development/python-modules/crewai-core/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "crewai-core";
-  version = "1.15.45";
+  version = "1.15.51";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = finalAttrs.version;
-    hash = "sha256-zrZLtQr/qV79tdx0evGUxmSaGa983xc+62zCk4XjmyI=";
+    hash = "sha256-YU5JahDTgOe0Ew+Ejbogc5+Ay7YY5IaI12G+2uVSUjg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/lib/crewai-core";
