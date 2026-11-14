From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yamllint: 1.37.1 -> 1.38.0
Date: Sat, 14 Nov 2026 11:08:22 +0000
Message-ID: <588081.patch.eb841cafac95@nixpkgs.nixlore.dev>
In-Reply-To: <588081@nixpkgs.nixlore.dev>
References: <588081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588081/commits/eb841cafac956b71d530036bc85717ea40341619
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/python-modules/yamllint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yamllint/default.nix b/pkgs/development/python-modules/yamllint/default.nix
index 89e05ca361b1..ae7bdd372bf4 100644
--- a/pkgs/development/python-modules/yamllint/default.nix
+++ b/pkgs/development/python-modules/yamllint/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "yamllint";
-  version = "1.37.1";
+  version = "1.38.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adrienverge";
     repo = "yamllint";
     tag = "v${version}";
-    hash = "sha256-CohqiBoQcgvGVP0Bt6U768BY1aIwh59YRsgzJfaDmP0=";
+    hash = "sha256-4H8tbn2TRzTGIXmP9Hnmc93rGSLsWh5A5R9KAIz0mKM=";
   };
 
   build-system = [ setuptools ];
