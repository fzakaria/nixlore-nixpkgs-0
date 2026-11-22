From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.17.3 -> 7.17.4
Date: Sun, 22 Nov 2026 01:15:36 +0000
Message-ID: <591548.patch.775260c139a2@nixpkgs.nixlore.dev>
In-Reply-To: <591548@nixpkgs.nixlore.dev>
References: <591548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591548/commits/775260c139a22d43f4ba2eb927514576ec4f85dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.17.3...7.17.4

Changelog: https://github.com/coveragepy/coveragepy/blob/7.17.4/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 0959c0706bed..be65a95f2169 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coverage";
-  version = "7.17.3";
+  version = "7.17.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveragepy";
     repo = "coveragepy";
     tag = finalAttrs.version;
-    hash = "sha256-b25tw1DXtxuX7jtgLy/ffXEgqK3wT9hMJ+ly09nOjk8=";
+    hash = "sha256-oFZ88sq0A1bCbum4OG54NUxv7xC6tg482jIsrvPh5zY=";
   };
 
   build-system = [ setuptools ];
