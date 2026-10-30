From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261023 -> 1.1.2.20261029
Date: Fri, 30 Oct 2026 08:23:24 +0000
Message-ID: <580828.patch.b047eb30293c@nixpkgs.nixlore.dev>
In-Reply-To: <580828@nixpkgs.nixlore.dev>
References: <580828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580828/commits/b047eb30293c3552c28fe207dcd846db33d58d43
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261029-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 1490d5d40b26..b06c2eac3435 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261023";
+  version = "1.1.2.20261029";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-K/likO/h0ImGHnWTh9pr97FFz4yvfHe4VI8rZX6iITk=";
+    hash = "sha256-Z4jZXSTAw+byRxXqN12rd7HPDH+hSDwd5IcYvCSy8F4=";
   };
 
   postPatch = ''
