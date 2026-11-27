From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scim2-tester: 0.6.4 -> 0.6.6
Date: Fri, 27 Nov 2026 10:49:11 +0000
Message-ID: <594058.patch.a6850ef95dff@nixpkgs.nixlore.dev>
In-Reply-To: <594058@nixpkgs.nixlore.dev>
References: <594058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594058/commits/a6850ef95dff0fad6a6d8251a8c3378e24d53f4c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a979c3bee0c038ddbde9a019fc5a8ee67464884)
---
 pkgs/development/python-modules/scim2-tester/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index 43d6e44fc495..0f2d1b1c6329 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "scim2-tester";
-  version = "0.6.4";
+  version = "0.6.6";
 
   pyproject = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "python-scim";
     repo = "scim2-tester";
     tag = version;
-    hash = "sha256-V57yIi/0SbvRxqtXbZ5TKbNzieVZpIhx3l0Kwm/N7JE=";
+    hash = "sha256-xg3TJTQa/ozrkeYC503SoJ5Ag0Snqzu6/bpQnAKYCx8=";
   };
 
   postPatch = ''
