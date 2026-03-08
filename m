From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.minisbd: 0.9.3 -> 0.9.5
Date: Sun, 08 Mar 2026 21:20:08 +0000
Message-ID: <498028.patch.6d70fc7823fb@nixpkgs.nixlore.dev>
In-Reply-To: <498028@nixpkgs.nixlore.dev>
References: <498028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498028/commits/6d70fc7823fb0100f81f97cb9db69c2f84d0c4d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/minisbd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/minisbd/default.nix b/pkgs/development/python-modules/minisbd/default.nix
index 51e49500160e..da486a37d448 100644
--- a/pkgs/development/python-modules/minisbd/default.nix
+++ b/pkgs/development/python-modules/minisbd/default.nix
@@ -11,14 +11,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "minisbd";
-  version = "0.9.3";
+  version = "0.9.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LibreTranslate";
     repo = "MiniSBD";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QAIuggOxoFeod4CaTDXDQj6UGwRpy4N1Pw0pTXHs7/A=";
+    hash = "sha256-qoST0w4XEbz67dHIe/qaTAm14SDY1Z9ldAHvNLqjzrU=";
   };
 
   build-system = [ hatchling ];
