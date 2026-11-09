From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.guppy3: 3.1.7 -> 3.2.0
Date: Mon, 09 Nov 2026 10:41:05 +0000
Message-ID: <585377.patch.2dd870144fb4@nixpkgs.nixlore.dev>
In-Reply-To: <585377@nixpkgs.nixlore.dev>
References: <585377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585377/commits/2dd870144fb44c0dd8df0125e3585a57a903591f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zhuyifei1999/guppy3/compare/v3.1.7...v3.2.0

Changelog: https://github.com/zhuyifei1999/guppy3/blob/v3.2.0/ChangeLog
---
 pkgs/development/python-modules/guppy3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guppy3/default.nix b/pkgs/development/python-modules/guppy3/default.nix
index 836f7c782ebd..d585bb7f3505 100644
--- a/pkgs/development/python-modules/guppy3/default.nix
+++ b/pkgs/development/python-modules/guppy3/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "guppy3";
-  version = "3.1.7";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhuyifei1999";
     repo = "guppy3";
     tag = "v${version}";
-    hash = "sha256-/vu47Mzi4q1g6JOoM01j/V1SDNMSJlP/ohuip5t+GtE=";
+    hash = "sha256-tIKP5Xgc3ujGN+hRcs23LcoJ+pgO5kK+tHTMcOv1GJM=";
   };
 
   build-system = [ setuptools ];
