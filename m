From: "Xyz00777" <52142054+Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update mitogen version to 0.3.50
Date: Sun, 21 Jun 2026 17:15:26 +0000
Message-ID: <533968.patch.f820dfd357cc@nixpkgs.nixlore.dev>
In-Reply-To: <533968@nixpkgs.nixlore.dev>
References: <533968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533968/commits/f820dfd357cc92ae9bb5b65e953ec006c8ba0115
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/mitogen-hq/mitogen/blob/v0.3.50/docs/changelog.rst
---
 pkgs/development/python-modules/mitogen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitogen/default.nix b/pkgs/development/python-modules/mitogen/default.nix
index b4e6017096f6..5fef1bf8130b 100644
--- a/pkgs/development/python-modules/mitogen/default.nix
+++ b/pkgs/development/python-modules/mitogen/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mitogen";
-  version = "0.3.49";
+  version = "0.3.50";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitogen-hq";
     repo = "mitogen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gOb4W9EO5YRNoTJlsTTNybJF9FvDDTNdYFrGjyFbXzY=";
+    hash = "sha256-4mORZF+aphW3jE1PLDzR9XDRGyn7Fubncad9gjU2lxg=";
   };
 
   build-system = [ setuptools ];
