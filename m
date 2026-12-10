From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.portion: 2.6.3 -> 2.6.4
Date: Thu, 10 Dec 2026 15:56:45 +0000
Message-ID: <600388.patch.8ed9f8c8e9fd@nixpkgs.nixlore.dev>
In-Reply-To: <600388@nixpkgs.nixlore.dev>
References: <600388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600388/commits/8ed9f8c8e9fd65ade6f8928cf663a1476947bb60
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexandreDecan/portion/compare/2.6.3...2.6.4

Changelog: https://github.com/AlexandreDecan/portion/blob/2.6.4/CHANGELOG.md
---
 pkgs/development/python-modules/portion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/portion/default.nix b/pkgs/development/python-modules/portion/default.nix
index 63cd8d092d49..b871f1846994 100644
--- a/pkgs/development/python-modules/portion/default.nix
+++ b/pkgs/development/python-modules/portion/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "portion";
-  version = "2.6.3";
+  version = "2.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AlexandreDecan";
     repo = "portion";
     tag = finalAttrs.version;
-    hash = "sha256-2v93zKB9oowjklxRTkZtb1yk7XpOA0tEe6f6rQqPerY=";
+    hash = "sha256-8onKovcwtPKJ0iy+Bmwq8vIm80saYpFG2KePmvb6F6E=";
   };
 
   build-system = [ hatchling ];
