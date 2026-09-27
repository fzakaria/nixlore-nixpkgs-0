From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioftp: 0.28.0 -> 0.28.3
Date: Sun, 27 Sep 2026 09:12:56 +0000
Message-ID: <567386.patch.2dea07f539bb@nixpkgs.nixlore.dev>
In-Reply-To: <567386@nixpkgs.nixlore.dev>
References: <567386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567386/commits/2dea07f539bbb1e7fa70ce6fce3a4030d7c077e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioftp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioftp/default.nix b/pkgs/development/python-modules/aioftp/default.nix
index a5485971095d..ee4c326d4214 100644
--- a/pkgs/development/python-modules/aioftp/default.nix
+++ b/pkgs/development/python-modules/aioftp/default.nix
@@ -15,12 +15,12 @@
 
 buildPythonPackage rec {
   pname = "aioftp";
-  version = "0.28.0";
+  version = "0.28.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MR9m6f9yYFX3PnR2T7YuCXq4Btoxd8E/E1bI5+r5pl0=";
+    hash = "sha256-8FTzryhbSVhiEiDwTOdV5YkHFAGB6V76hZNpCRyS0EA=";
   };
 
   build-system = [ setuptools ];
