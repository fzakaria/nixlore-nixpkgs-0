From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm: 0.37.1 -> 0.38
Date: Wed, 02 Dec 2026 02:42:24 +0000
Message-ID: <596385.patch.596cfa711236@nixpkgs.nixlore.dev>
In-Reply-To: <596385@nixpkgs.nixlore.dev>
References: <596385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596385/commits/596cfa71123683a05977d29f5810b5c9473437a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://llm.datasette.io/en/stable/changelog.html#v0-38

Fixes `llm logs` on legacy tool results with attachments under
SQLite 3.54.1, which no longer returns a JSON subtype from scalar
subqueries (simonw/llm#1879).

(cherry picked from commit c38d19ee47455f304154855ef878176b04d37306)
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
