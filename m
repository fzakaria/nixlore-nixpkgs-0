From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.6.34 -> 0.6.36
Date: Sun, 09 Nov 2025 11:02:15 +0000
Message-ID: <460024.patch.6824e92aa657@nixpkgs.nixlore.dev>
In-Reply-To: <460024@nixpkgs.nixlore.dev>
References: <460024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460024/commits/6824e92aa65795d3ee33c69fb8b33322e3d7c12f
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/v0.6.34...v0.6.36

Changelog: https://github.com/open-webui/open-webui/blob/v0.6.36/CHANGELOG.md
---
 pkgs/by-name/op/open-webui/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 488a99f7d171..1fe667061bb5 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -9,13 +9,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.6.34";
+  version = "0.6.36";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-crjBVR0ZXUYck4pyLNb1IO9IoQ6MFBnCKEBsi0/JXCI=";
+    hash = "sha256-7+KFMmiJZB14kUtkKxTLZrZ2bA2MR1qA/cx7GX+FnUw=";
   };
 
   frontend = buildNpmPackage rec {
@@ -32,7 +32,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-ofw/leDcfrc+Bp93s9BkB3WFs8qQgiWUag7gvdPJdlo=";
+    npmDepsHash = "sha256-CEjWmDcHHr0PeltETi5uIdoQ2C2Twmg+gDBZT5myo/E=";
 
     # See https://github.com/open-webui/open-webui/issues/15880
     npmFlags = [
@@ -212,7 +212,6 @@ python3Packages.buildPythonApplication rec {
       pymilvus
       pymongo
       qdrant-client
-      tencentcloud-sdk-python
     ]
     ++ moto.optional-dependencies.s3
     ++ postgres;
