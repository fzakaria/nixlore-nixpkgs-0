From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] posting: 2.11.0 -> 2.11.2
Date: Wed, 14 Oct 2026 07:29:44 +0000
Message-ID: <573921.patch.cf015047eb77@nixpkgs.nixlore.dev>
In-Reply-To: <573921@nixpkgs.nixlore.dev>
References: <573921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573921/commits/cf015047eb77e8bc450d697e622f3522fb1523fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/posting/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
index d186119d84e3..2721213471d7 100644
--- a/pkgs/by-name/po/posting/package.nix
+++ b/pkgs/by-name/po/posting/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "posting";
-  version = "2.11.0";
+  version = "2.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darrenburns";
     repo = "posting";
     tag = finalAttrs.version;
-    hash = "sha256-2mLcHBynA5QmA70XSiuoJz7xpzMFAIY1frqNclU7HHs=";
+    hash = "sha256-7qRhxBbojQ9aTN7vVp2Pn6sD08jTE7L3uW2I+sIeMGM=";
   };
 
   pythonRelaxDeps = true;
