From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-recording: 0.14.0 -> 0.14.1
Date: Tue, 03 Nov 2026 23:38:08 +0000
Message-ID: <582889.patch.1488da361c44@nixpkgs.nixlore.dev>
In-Reply-To: <582889@nixpkgs.nixlore.dev>
References: <582889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582889/commits/1488da361c449c6a01f2a44020adedeae72a34ec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kiwicom/pytest-recording/compare/v0.14.0...v0.14.1

Changelog: https://github.com/kiwicom/pytest-recording/blob/v0.14.1/docs/changelog.rst
---
 pkgs/development/python-modules/pytest-recording/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-recording/default.nix b/pkgs/development/python-modules/pytest-recording/default.nix
index b9ab5d34eb55..a3e919b71b59 100644
--- a/pkgs/development/python-modules/pytest-recording/default.nix
+++ b/pkgs/development/python-modules/pytest-recording/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-recording";
-  version = "0.14.0";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kiwicom";
     repo = "pytest-recording";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C2eiuOIxXjwcxk57JepFItym9OqZtwpTOog4CiX7PnE=";
+    hash = "sha256-7rbDS46E9NRgT5C83CYWspK7dxDRLFQoZd2w6h7bEq8=";
   };
 
   build-system = [ hatchling ];
