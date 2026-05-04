From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.args: set license
Date: Mon, 04 May 2026 10:18:47 +0000
Message-ID: <516430.patch.4082bbd5089d@nixpkgs.nixlore.dev>
In-Reply-To: <516430@nixpkgs.nixlore.dev>
References: <516430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516430/commits/4082bbd5089dd11c5ad0cfe9b12dadb4bb64930e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/kennethreitz-archive/args/blob/master/LICENSE
---
 pkgs/development/python-modules/args/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/args/default.nix b/pkgs/development/python-modules/args/default.nix
index 7f1bc1a7ed3d..f706962de445 100644
--- a/pkgs/development/python-modules/args/default.nix
+++ b/pkgs/development/python-modules/args/default.nix
@@ -17,5 +17,6 @@ buildPythonPackage rec {
   meta = {
     description = "Command Arguments for Humans";
     homepage = "https://github.com/kennethreitz/args";
+    license = lib.licenses.bsd2;
   };
 }
