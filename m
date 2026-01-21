From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] nominal: update nominal client package to 1.104.3
Date: Wed, 21 Jan 2026 15:38:25 +0000
Message-ID: <482317.patch.436a26d6ef67@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317/commits/436a26d6ef675d6f57d4b965ba1afe5cd1080537
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nominal/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nominal/default.nix b/pkgs/development/python-modules/nominal/default.nix
index c4183dfa4107..8a17256c57b1 100644
--- a/pkgs/development/python-modules/nominal/default.nix
+++ b/pkgs/development/python-modules/nominal/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   requests,
   nominal-api,
+  nominal-streaming-py,
   nominal-api-protos,
   python-dateutil,
   conjure-python-client,
@@ -20,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "nominal";
-  version = "1.71.0";
+  version = "1.104.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nominal-io";
     repo = "nominal-client";
     tag = "v${version}";
-    hash = "sha256-C0afrzWlq2Z3a21MIJ/3XgvjkEZONwBgCZ+06XIYFGE=";
+    hash = "sha256-+hJzDQND+eQ/za+V7HXHhwoGfIusXBUUWWSYwWu39ew=";
   };
 
   build-system = [ hatchling ];
@@ -36,6 +37,7 @@ buildPythonPackage rec {
     requests
     conjure-python-client
     nominal-api
+    nominal-streaming-py
     python-dateutil
     pandas
     typing-extensions
