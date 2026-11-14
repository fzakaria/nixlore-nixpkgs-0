From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskhound: 1.1.5 -> 1.2.0
Date: Sat, 14 Nov 2026 12:34:11 +0000
Message-ID: <588140.patch.6a9c3eca32f7@nixpkgs.nixlore.dev>
In-Reply-To: <588140@nixpkgs.nixlore.dev>
References: <588140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588140/commits/6a9c3eca32f7df10340d0dbdcf6410fdbcd760de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/1r0BIT/TaskHound/releases/tag/v1.2.0
---
 pkgs/by-name/ta/taskhound/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taskhound/package.nix b/pkgs/by-name/ta/taskhound/package.nix
index 1df54f53b368..ec6124c9ca9e 100644
--- a/pkgs/by-name/ta/taskhound/package.nix
+++ b/pkgs/by-name/ta/taskhound/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "taskhound";
-  version = "1.1.5";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "1r0BIT";
     repo = "TaskHound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OVCHdhfMkeFUgdvVY6uMBqWpJNIHE4cHFzy1XstvnyU=";
+    hash = "sha256-V5jyB1uufpdM2L647REmwAHWR2vBxtebvrfTnXBp5Jo=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -26,6 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ldap3
     neo4j
     pycryptodome
+    python-registry
     requests
     rich
     rich-argparse
