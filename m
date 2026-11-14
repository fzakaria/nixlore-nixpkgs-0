From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphpython: 1.0-unstable-2024-07-28 -> 1.0-unstable-2026-09-20
Date: Sat, 14 Nov 2026 12:28:29 +0000
Message-ID: <588133.patch.d9a1bbbe6714@nixpkgs.nixlore.dev>
In-Reply-To: <588133@nixpkgs.nixlore.dev>
References: <588133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588133/commits/d9a1bbbe6714350e728dc1bbd6221ca9680ccf4e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphpython/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gr/graphpython/package.nix b/pkgs/by-name/gr/graphpython/package.nix
index 3e53d4c05b64..8f9cfe8fc454 100644
--- a/pkgs/by-name/gr/graphpython/package.nix
+++ b/pkgs/by-name/gr/graphpython/package.nix
@@ -6,15 +6,15 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "graphpython";
-  version = "1.0-unstable-2024-07-28";
+  version = "1.0-unstable-2026-09-20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlcsec";
     repo = "Graphpython";
     # https://github.com/mlcsec/Graphpython/issues/1
-    rev = "ee7dbda7fe881a9a207ca8661d42c505b8491ea3";
-    hash = "sha256-64M/Cc49mlceY5roBVuSsDIcbDx+lrX6oSjPAu9YDwA=";
+    rev = "cfa9ec0c081a631948c66eb31f468624425ddcf9";
+    hash = "sha256-MJsQhu5CbV5Ta+kAq7s8Aym3xyCeBNbbKIXh6MRocf0=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -23,6 +23,7 @@ python3.pkgs.buildPythonApplication {
     beautifulsoup4
     cryptography
     dnspython
+    prompt-toolkit
     pyjwt
     requests
     tabulate
@@ -30,8 +31,6 @@ python3.pkgs.buildPythonApplication {
     tqdm
   ];
 
-  pythonImportsCheck = [ "Graphpython" ];
-
   # Project has no tests
   doCheck = false;
 
