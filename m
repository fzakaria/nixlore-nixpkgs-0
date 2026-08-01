From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-telegram: 0.19.0 -> 1.0.0
Date: Sat, 01 Aug 2026 10:03:09 +0000
Message-ID: <548030.patch.713756a51676@nixpkgs.nixlore.dev>
In-Reply-To: <548030@nixpkgs.nixlore.dev>
References: <548030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548030/commits/713756a51676f4d39556e90a02555143c4614bea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-telegram/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram/default.nix b/pkgs/development/python-modules/python-telegram/default.nix
index 68f9de681e7b..93b2e53f6896 100644
--- a/pkgs/development/python-modules/python-telegram/default.nix
+++ b/pkgs/development/python-modules/python-telegram/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-telegram";
-  version = "0.19.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alexander-akhmetov";
     repo = "python-telegram";
     tag = version;
-    hash = "sha256-JnU59DZXpnaZXIY/apXQ2gBgiwT12rJIeVqzaP0l7Zk=";
+    hash = "sha256-0Bjqb0F6iJcmgHF4aDmNV26ZpkPf18ZbYKIBJfQLnt8=";
   };
 
   postPatch = ''
