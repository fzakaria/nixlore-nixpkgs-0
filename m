From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.synthetic-home: 5.0.2 -> 5.0.3
Date: Wed, 10 Jun 2026 18:59:06 +0000
Message-ID: <530474.patch.14cec1f6d190@nixpkgs.nixlore.dev>
In-Reply-To: <530474@nixpkgs.nixlore.dev>
References: <530474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530474/commits/14cec1f6d19002fb21ad88d99372efa216d80c56
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/synthetic-home/compare/5.0.2...5.0.3

Changelog: https://github.com/allenporter/synthetic-home/releases/tag/5.0.3
---
 pkgs/development/python-modules/synthetic-home/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/synthetic-home/default.nix b/pkgs/development/python-modules/synthetic-home/default.nix
index 6c974e90bdd7..a8eb8c9450c7 100644
--- a/pkgs/development/python-modules/synthetic-home/default.nix
+++ b/pkgs/development/python-modules/synthetic-home/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "synthetic-home";
-  version = "5.0.2";
+  version = "5.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "synthetic-home";
     tag = finalAttrs.version;
-    hash = "sha256-u5suLTK7Cdp6IKVxnmiw8p+xQiXV5nfc6QUvpqCyxTk=";
+    hash = "sha256-oXZVnw4Oc0jC1TBVTV4EI3Ta1zsqLop+c8uyEzAFpLI=";
   };
 
   build-system = [ setuptools ];
