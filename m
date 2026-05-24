From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cornice: drop marshmallow test dep for marshmallow 4
Date: Sun, 24 May 2026 02:58:27 +0000
Message-ID: <523526.patch.dded4719cfe3@nixpkgs.nixlore.dev>
In-Reply-To: <523526@nixpkgs.nixlore.dev>
References: <523526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523526/commits/dded4719cfe31e089f9b8e1d1536d8f5c7a1877e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cornice/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cornice/default.nix b/pkgs/development/python-modules/cornice/default.nix
index c35930d1ff5d..cee8a38076eb 100644
--- a/pkgs/development/python-modules/cornice/default.nix
+++ b/pkgs/development/python-modules/cornice/default.nix
@@ -8,7 +8,6 @@
   pytestCheckHook,
   pytest-cache,
   webtest,
-  marshmallow,
   colander,
 }:
 
@@ -35,7 +34,6 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-cache
     webtest
-    marshmallow
     colander
   ];
   pythonImportsCheck = [ "cornice" ];
