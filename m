From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiowebostv: 0.7.5 -> 0.8.0
Date: Thu, 30 Jul 2026 16:17:09 +0000
Message-ID: <547443.patch.2b3fe3962b35@nixpkgs.nixlore.dev>
In-Reply-To: <547443@nixpkgs.nixlore.dev>
References: <547443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547443/commits/2b3fe3962b355d93148133753164a7fdacff76f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiowebostv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
index 7ffa4ddb205b..84210dd56431 100644
--- a/pkgs/development/python-modules/aiowebostv/default.nix
+++ b/pkgs/development/python-modules/aiowebostv/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiowebostv";
-  version = "0.7.5";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiowebostv";
     tag = "v${version}";
-    hash = "sha256-3O1NiFNzlWIR/9JR2Y7t9tL4t7tJ6haNwsS5r4m7lMM=";
+    hash = "sha256-9wDXVvlRsQ53U6tnqaR+SspCcSSh8Zuk651DZaL/s1o=";
   };
 
   postPatch = ''
