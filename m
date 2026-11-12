From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] slh-dsa: remove unused dependency
Date: Thu, 12 Nov 2026 14:06:57 +0000
Message-ID: <587208.patch.2ae52a1b8267@nixpkgs.nixlore.dev>
In-Reply-To: <587208@nixpkgs.nixlore.dev>
References: <587208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587208/commits/2ae52a1b82670b76bcd9f263422178b928a1f8ea
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/slh-dsa/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/slh-dsa/default.nix b/pkgs/development/python-modules/slh-dsa/default.nix
index 12ba26508a2d..01c303a2ad98 100644
--- a/pkgs/development/python-modules/slh-dsa/default.nix
+++ b/pkgs/development/python-modules/slh-dsa/default.nix
@@ -5,7 +5,6 @@
   setuptools,
   mypy,
   pytestCheckHook,
-  pytest-xdist,
 }:
 
 buildPythonPackage rec {
@@ -30,7 +29,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-xdist
   ];
 
   meta = {
