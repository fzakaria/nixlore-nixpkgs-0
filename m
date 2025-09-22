From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zc-buildout: 3.3 -> 4.1.12
Date: Mon, 22 Sep 2025 00:08:22 +0000
Message-ID: <445093.patch.a13786c82910@nixpkgs.nixlore.dev>
In-Reply-To: <445093@nixpkgs.nixlore.dev>
References: <445093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445093/commits/a13786c829106be9b45e0da213f0ca6f04b045ff
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/buildout/buildout/compare/refs/tags/3.3...refs/tags/4.1.12
---
 pkgs/development/python-modules/zc-buildout/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zc-buildout/default.nix b/pkgs/development/python-modules/zc-buildout/default.nix
index fa947a007b2a..329d39e1f7a0 100644
--- a/pkgs/development/python-modules/zc-buildout/default.nix
+++ b/pkgs/development/python-modules/zc-buildout/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "zc-buildout";
-  version = "3.3";
+  version = "4.1.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "buildout";
     repo = "buildout";
     tag = version;
-    hash = "sha256-o/iMCc8Jf+jNCHu3OnbCxD+oukoH/b7SUsdm6traO7k=";
+    hash = "sha256-4MutmUuF4WdoD/wdhYtpVvOYBJEv+2JVkskmO6sz24U=";
   };
 
   build-system = [ setuptools ];
