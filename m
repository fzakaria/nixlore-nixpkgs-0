From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.bentoml: 1.4.23 -> 1.4.25
Date: Sat, 27 Sep 2025 18:17:29 +0000
Message-ID: <446720.patch.09184fe0d4ac@nixpkgs.nixlore.dev>
In-Reply-To: <446720@nixpkgs.nixlore.dev>
References: <446720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446720/commits/09184fe0d4ac8bed50296ef12fac86880fc13a01
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bentoml/BentoML/releases/tag/v1.4.25
---
 pkgs/development/python-modules/bentoml/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bentoml/default.nix b/pkgs/development/python-modules/bentoml/default.nix
index 962a32b5f0d0..c4864595ae48 100644
--- a/pkgs/development/python-modules/bentoml/default.nix
+++ b/pkgs/development/python-modules/bentoml/default.nix
@@ -57,6 +57,7 @@
   pyyaml,
   questionary,
   rich,
+  rich-toolkit,
   schema,
   simple-di,
   starlette,
@@ -79,7 +80,7 @@
 }:
 
 let
-  version = "1.4.23";
+  version = "1.4.25";
   aws = [ fs-s3fs ];
   grpc = [
     grpcio
@@ -129,7 +130,7 @@ let
     owner = "bentoml";
     repo = "BentoML";
     tag = "v${version}";
-    hash = "sha256-p9d8TyN09jJ2VotaAvbC9jxJ5kNC2S7VhkatzrDJ1TY=";
+    hash = "sha256-07LR0Q2inKRKn6NHHldv8kSFtCBcZvGd+VfEEhxc2Ac=";
   };
 in
 buildPythonPackage {
@@ -148,6 +149,7 @@ buildPythonPackage {
     "opentelemetry-sdk"
     "opentelemetry-semantic-conventions"
     "opentelemetry-util-http"
+    "rich-toolkit"
   ];
 
   build-system = [
@@ -195,6 +197,7 @@ buildPythonPackage {
     pyyaml
     questionary
     rich
+    rich-toolkit
     schema
     simple-di
     starlette
