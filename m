From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.17.2 -> 7.17.3
Date: Fri, 13 Nov 2026 22:52:02 +0000
Message-ID: <587876.patch.af2160dc4c7d@nixpkgs.nixlore.dev>
In-Reply-To: <587876@nixpkgs.nixlore.dev>
References: <587876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587876/commits/af2160dc4c7dfdce4c3e3cf3fed141b313a267de
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.17.2...7.17.3

Changelog: https://github.com/coveragepy/coveragepy/blob/7.17.3/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index eae18ec9d29a..0959c0706bed 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coverage";
-  version = "7.17.2";
+  version = "7.17.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveragepy";
     repo = "coveragepy";
     tag = finalAttrs.version;
-    hash = "sha256-w6S0Kj9VwID1o3dJL/DO64MZ3koFipGs5989y6s8hyo=";
+    hash = "sha256-b25tw1DXtxuX7jtgLy/ffXEgqK3wT9hMJ+ly09nOjk8=";
   };
 
   build-system = [ setuptools ];
