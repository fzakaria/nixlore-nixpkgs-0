From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pydantic-settings: 2.9.1 -> 2.10.1
Date: Tue, 15 Jul 2025 03:03:25 +0000
Message-ID: <425280.patch.c71caa435caa@nixpkgs.nixlore.dev>
In-Reply-To: <425280@nixpkgs.nixlore.dev>
References: <425280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425280/commits/c71caa435caaccd17ccd30feef9049286afdd71b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/pydantic-settings/releases/tag/2.10.0
https://github.com/pydantic/pydantic-settings/releases/tag/2.10.1
---
 .../python-modules/pydantic-settings/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
index 624daaa04a9b..cf0144cf7368 100644
--- a/pkgs/development/python-modules/pydantic-settings/default.nix
+++ b/pkgs/development/python-modules/pydantic-settings/default.nix
@@ -14,7 +14,7 @@
 let
   self = buildPythonPackage rec {
     pname = "pydantic-settings";
-    version = "2.9.1";
+    version = "2.10.1";
     pyproject = true;
 
     disabled = pythonOlder "3.8";
@@ -22,8 +22,8 @@ let
     src = fetchFromGitHub {
       owner = "pydantic";
       repo = "pydantic-settings";
-      tag = "v${version}";
-      hash = "sha256-KcpDOdp8qDAgTI/+r6rb21UrjkeOFfCFnON1kMSKKSE=";
+      tag = version;
+      hash = "sha256-Bi5MIXB9fVE5hoyk8QxxaGa9+puAlW+YGdi/WMNf/RQ=";
     };
 
     build-system = [ hatchling ];
