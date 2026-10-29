From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyppeteer-ng: reduce test dependencies
Date: Thu, 29 Oct 2026 00:35:00 +0000
Message-ID: <580312.patch.3f2ed6e2f33b@nixpkgs.nixlore.dev>
In-Reply-To: <580312@nixpkgs.nixlore.dev>
References: <580312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580312/commits/3f2ed6e2f33b76399e0428fe92ff8304cccb96cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyppeteer-ng/default.nix   | 30 -------------------
 1 file changed, 30 deletions(-)

diff --git a/pkgs/development/python-modules/pyppeteer-ng/default.nix b/pkgs/development/python-modules/pyppeteer-ng/default.nix
index b5f612bddd8d..4f3250419b03 100644
--- a/pkgs/development/python-modules/pyppeteer-ng/default.nix
+++ b/pkgs/development/python-modules/pyppeteer-ng/default.nix
@@ -8,29 +8,14 @@
   certifi,
   diff-match-patch,
   fetchFromGitHub,
-  flake8,
   importlib-metadata,
-  livereload,
-  mypy,
-  networkx,
   ordered-set,
   pillow,
   pixelmatch,
   poetry-core,
-  pre-commit,
-  pydocstyle,
   pyee,
-  pylint,
-  pytest,
-  pytest-cov-stub,
-  pytest-timeout,
-  pytest-xdist,
   pytestCheckHook,
-  readme-renderer,
-  sphinx,
-  sphinxcontrib-asyncio,
   syncer,
-  tox,
   tqdm,
   typing-extensions,
   typing-inspect,
@@ -85,23 +70,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     aiohttp
     diff-match-patch
-    flake8
-    livereload
-    mypy
-    networkx
     pixelmatch
-    pre-commit
-    pydocstyle
-    pylint
-    pytest
-    pytest-cov-stub
-    pytest-timeout
-    pytest-xdist
-    readme-renderer
-    sphinx
-    sphinxcontrib-asyncio
     syncer
-    tox
     pytestCheckHook
   ];
 
