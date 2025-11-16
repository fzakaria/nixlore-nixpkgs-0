From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyoprf: make meta.homepage point to subdir
Date: Sun, 16 Nov 2025 19:59:41 +0000
Message-ID: <462348.patch.e8aa20f0634e@nixpkgs.nixlore.dev>
In-Reply-To: <462348@nixpkgs.nixlore.dev>
References: <462348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462348/commits/e8aa20f0634e19fda181f5a4d06f6fe116a87926
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyoprf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyoprf/default.nix b/pkgs/development/python-modules/pyoprf/default.nix
index 55e4a25cb672..ca3e61692cee 100644
--- a/pkgs/development/python-modules/pyoprf/default.nix
+++ b/pkgs/development/python-modules/pyoprf/default.nix
@@ -54,9 +54,9 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "tests/test.py" ];
 
   meta = {
+    homepage = "https://github.com/stef/liboprf/tree/master/python";
     inherit (liboprf.meta)
       description
-      homepage
       changelog
       license
       teams
