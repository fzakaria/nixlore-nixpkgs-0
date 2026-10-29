From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elevenlabs: 2.74.1 -> 2.75.0
Date: Thu, 29 Oct 2026 03:39:14 +0000
Message-ID: <580366.patch.4e83a93e9bb5@nixpkgs.nixlore.dev>
In-Reply-To: <580366@nixpkgs.nixlore.dev>
References: <580366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580366/commits/4e83a93e9bb57a0cf21ca5e8488078b86af803f1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elevenlabs/elevenlabs-python/compare/v2.74.1...v2.75.0

Changelog: https://github.com/elevenlabs/elevenlabs-python/releases/tag/v2.75.0
---
 pkgs/development/python-modules/elevenlabs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index 841ecbf94408..ad549cebca51 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elevenlabs";
-  version = "2.74.1";
+  version = "2.75.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elevenlabs";
     repo = "elevenlabs-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IRddjLxvm3YAYDRqHm2TqsmvsuzKFPtWcbaXYVVTovA=";
+    hash = "sha256-/lNlXEf4Q3k2ZvLUhDT/oBbglhE8XVj+ankEr5VXz88=";
   };
 
   build-system = [ poetry-core ];
