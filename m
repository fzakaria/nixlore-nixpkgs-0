From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxml-html-clean: 0.4.5 -> 0.4.7
Date: Tue, 03 Mar 2026 08:25:48 +0000
Message-ID: <496137.patch.bfea6b4c7d67@nixpkgs.nixlore.dev>
In-Reply-To: <496137@nixpkgs.nixlore.dev>
References: <496137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496137/commits/bfea6b4c7d67ea0e52980b4b89fe0ebb26248741
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxml-html-clean/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 964794322cd2..85d914dbea73 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxml-html-clean";
-  version = "0.4.5";
+  version = "0.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fedora-python";
     repo = "lxml_html_clean";
     tag = finalAttrs.version;
-    hash = "sha256-R2FRaIgO0n9hNbKY4HYeqO0THXrXYokQekqers/Q1ao=";
+    hash = "sha256-z2bm8dFAkAqHYov/y3pTt129pV79CGd9wY7LL4Z282A=";
   };
 
   build-system = [ setuptools ];
