From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.idna: 3.11 -> 3.13
Date: Wed, 22 Apr 2026 01:50:15 +0000
Message-ID: <512235.patch.9896f1c341a9@nixpkgs.nixlore.dev>
In-Reply-To: <512235@nixpkgs.nixlore.dev>
References: <512235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512235/commits/9896f1c341a94861ab266525328739bde4e8df75
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kjd/idna/compare/v3.11...v3.13

Changelog: https://github.com/kjd/idna/releases/tag/v3.12
           https://github.com/kjd/idna/releases/tag/v3.13
---
 pkgs/development/python-modules/idna/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/idna/default.nix b/pkgs/development/python-modules/idna/default.nix
index aefe7334db73..9d4cbee7e5a1 100644
--- a/pkgs/development/python-modules/idna/default.nix
+++ b/pkgs/development/python-modules/idna/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "idna";
-  version = "3.11";
+  version = "3.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kjd";
     repo = "idna";
     tag = "v${version}";
-    hash = "sha256-4mnWOit+lrZnVslVyfalt6lv7qSYpLlyvET553SplJU=";
+    hash = "sha256-D72KUEwiFA/LdU/xE3sN+Abc6NpAsIlGSdB07V1nk68=";
   };
 
   build-system = [ flit-core ];
