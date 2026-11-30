From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.thinqconnect: 1.0.14 -> 1.0.15
Date: Mon, 30 Nov 2026 17:59:17 +0000
Message-ID: <595689.patch.2245599a4800@nixpkgs.nixlore.dev>
In-Reply-To: <595689@nixpkgs.nixlore.dev>
References: <595689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595689/commits/2245599a4800f06c6d7daa4ed087f82de2031cf3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thinq-connect/pythinqconnect/compare/1.0.14...1.0.15

Changelog: https://github.com/thinq-connect/pythinqconnect/blob/1.0.15/RELEASE_NOTES.md
---
 pkgs/development/python-modules/thinqconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/thinqconnect/default.nix b/pkgs/development/python-modules/thinqconnect/default.nix
index 46c4af13ae20..423b7e1946d6 100644
--- a/pkgs/development/python-modules/thinqconnect/default.nix
+++ b/pkgs/development/python-modules/thinqconnect/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "thinqconnect";
-  version = "1.0.14";
+  version = "1.0.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thinq-connect";
     repo = "pythinqconnect";
     tag = version;
-    hash = "sha256-WF2Ci0a4HZpbMgMgtLfeCNZzg+C5qT+WOkAdQ7TXhkE=";
+    hash = "sha256-ptuQ2A6Au1ne0QvkXdiwXzrb0DDoyEvymGo3I1FjoQg=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
