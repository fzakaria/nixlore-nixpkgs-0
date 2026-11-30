From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm: 0.37.1 -> 0.38
Date: Mon, 30 Nov 2026 18:27:41 +0000
Message-ID: <595701.patch.c38d19ee4745@nixpkgs.nixlore.dev>
In-Reply-To: <595701@nixpkgs.nixlore.dev>
References: <595701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595701/commits/c38d19ee47455f304154855ef878176b04d37306
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://llm.datasette.io/en/stable/changelog.html#v0-38

Fixes `llm logs` on legacy tool results with attachments under
SQLite 3.54.1, which no longer returns a JSON subtype from scalar
subqueries (simonw/llm#1879).
---
 pkgs/development/python-modules/llm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index a58fc7082c73..e25c09bf02da 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -178,7 +178,7 @@ let
   );
   llm = buildPythonPackage (finalAttrs: {
     pname = "llm";
-    version = "0.37.1";
+    version = "0.38";
     pyproject = true;
 
     build-system = [ setuptools ];
@@ -187,7 +187,7 @@ let
       owner = "simonw";
       repo = "llm";
       tag = finalAttrs.version;
-      hash = "sha256-dJoECKdRbGCAT2Q7M1pBWL37w+4qRxo+ChfdMJBVIQc=";
+      hash = "sha256-rlzrVOgvqtqU4I1y7ioyhHsSNxjmHkrsqz/Z7AYDiD0=";
     };
 
     patches = [
